<#
.SYNOPSIS
    抖音对标视频标准下载器（强制 H.264/avc1 优先，严禁 ByteVC2，同步导出 00_metadata.md）
.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File scripts\download_douyin_h264.ps1 `
        -AwemeIds "7719892434129341696,7721952560877959881" `
        -ProjectDir "C:\Users\legao\.gemini\antigravity\scratch\ai_video_studio\projects\02_外星人科普"
#>
param(
    [Parameter(Mandatory=$true)][string]$AwemeIds,
    [Parameter(Mandatory=$true)][string]$ProjectDir,
    [int]$StartIndex = 1,
    [switch]$AppendMetadata
)

$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$cfgPath = Join-Path $env:USERPROFILE ".gemini\config\mcp_config.json"
$cfg = Get-Content -Raw -Encoding UTF8 $cfgPath | ConvertFrom-Json
$auth = $cfg.mcpServers.'tikhub-douyin'.headers.Authorization
if (-not $auth) { throw "未在 mcp_config.json 中找到 tikhub-douyin Authorization" }

$rawDir = Join-Path $ProjectDir "00_raw_videos"
$cardsDir = Join-Path $ProjectDir "01_cards"
New-Item -ItemType Directory -Force -Path $rawDir, $cardsDir | Out-Null

$idList = ($AwemeIds -split '[,\s]+' | Where-Object { $_ -match '^\d+$' } | Select-Object -Unique)
if ($idList.Count -eq 0) { throw "未提供有效 aweme_id" }

function Sanitize-Name([string]$s, [int]$maxLen = 18) {
    if (-not $s) { return "untitled" }
    $clean = ($s -replace '[\\/:*?"<>|\r\n#\[\]@]', '' -replace '\s+', '').Trim()
    if ($clean.Length -gt $maxLen) { $clean = $clean.Substring(0, $maxLen) }
    if (-not $clean) { return "untitled" }
    return $clean
}

function Get-Mp4Codecs([string]$path) {
    $bytes = [System.IO.File]::ReadAllBytes($path)
    $headLen = [Math]::Min(262144, $bytes.Length)
    $tailStart = [Math]::Max(0, $bytes.Length - 524288)
    $tailLen = $bytes.Length - $tailStart
    $s = [System.Text.Encoding]::ASCII.GetString($bytes, 0, $headLen) +
         [System.Text.Encoding]::ASCII.GetString($bytes, $tailStart, $tailLen)
    $codecs = @()
    foreach ($tag in @('avc1','hvc1','hev1','av01','vp09','mp4a','vvc1','bvc2')) {
        if ($s.Contains($tag)) { $codecs += $tag }
    }
    return $codecs
}

function Collect-StandardUrls($aw) {
    $urls = @()
    $seen = @{}
    $v = $aw.video
    if (-not $v) { return $urls }

    function Add-Urls($tag, $list) {
        if (-not $list) { return }
        foreach ($u in $list) {
            if ($u -and -not $seen.ContainsKey($u)) {
                $seen[$u] = $true
                $script:urlsRef += @{ tag=$tag; url=$u }
            }
        }
    }
    $script:urlsRef = @()

    # 1. 最高优先：明确 H.264 (avc1) 字段
    foreach ($f in @('play_addr_h264', 'play_addr_264')) {
        if ($v.$f -and $v.$f.url_list) { Add-Urls $f $v.$f.url_list }
    }
    # 2. 次优先：bit_rate 中严格为 H.264 (is_h265 == 0 且 is_bytevc1 != 1/2)
    if ($v.bit_rate) {
        $br264 = $v.bit_rate | Where-Object {
            $_.is_h265 -eq 0 -and ($null -eq $_.is_bytevc1 -or $_.is_bytevc1 -eq 0)
        } | Sort-Object bit_rate -Descending
        foreach ($b in $br264) { Add-Urls "br_h264_$($b.gear_name)" $b.play_addr.url_list }
    }
    # 3. 常规 play_addr
    if ($v.play_addr -and $v.play_addr.url_list) { Add-Urls 'play_addr' $v.play_addr.url_list }
    # 4. 严格标准 H.265 (is_h265 == 1，严禁 2 = ByteVC2!)
    if ($v.bit_rate) {
        $br265 = $v.bit_rate | Where-Object { $_.is_h265 -eq 1 -and $_.is_bytevc1 -ne 2 } | Sort-Object bit_rate -Descending
        foreach ($b in $br265) { Add-Urls "br_h265_$($b.gear_name)" $b.play_addr.url_list }
    }
    return $script:urlsRef
}

function Try-DownloadVerified($urls, [string]$destPath) {
    $tmp = $destPath + ".part"
    foreach ($item in $urls) {
        try {
            $wc = New-Object System.Net.WebClient
            $wc.Headers.Add('User-Agent', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36')
            $wc.Headers.Add('Referer', 'https://www.douyin.com/')
            $wc.DownloadFile($item.url, $tmp)
            $fi = Get-Item $tmp
            if ($fi.Length -lt 100000) { continue }
            $codecs = Get-Mp4Codecs $tmp
            # 必须包含 avc1 (首选) 或标准 hvc1/hev1；严禁无标准视频轨的 ByteVC2
            if (($codecs -contains 'avc1') -or ($codecs -contains 'hvc1') -or ($codecs -contains 'hev1')) {
                Move-Item -LiteralPath $tmp -Destination $destPath -Force
                return @{ ok=$true; tag=$item.tag; codecs=($codecs -join ','); mb=[Math]::Round($fi.Length/1MB,2) }
            } else {
                Write-Output "  [跳过非标准编码] $($item.tag) codecs=$($codecs -join ',')"
            }
        } catch {
            # 尝试下一镜像
        }
    }
    Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue
    return @{ ok=$false }
}

# 批量拉取元数据
$awMap = @{}
try {
    $wc = New-Object System.Net.WebClient
    $wc.Encoding = [System.Text.Encoding]::UTF8
    $wc.Headers.Add('Authorization', $auth)
    $wc.Headers.Add('Content-Type', 'application/json; charset=utf-8')
    $resp = $wc.UploadString("https://api.tikhub.io/api/v1/douyin/app/v3/fetch_multi_video", "POST", ($idList | ConvertTo-Json -Compress))
    $jb = $resp | ConvertFrom-Json
    $list = if ($jb.data -and $jb.data.aweme_details) { $jb.data.aweme_details } elseif ($jb.data -is [Array]) { $jb.data } else { @() }
    foreach ($aw in $list) { if ($aw.aweme_id) { $awMap["$($aw.aweme_id)"] = $aw } }
} catch {
    Write-Output "Batch fetch fallback: $($_.Exception.Message)"
}

foreach ($aid in $idList) {
    if (-not $awMap.ContainsKey($aid)) {
        try {
            $wc = New-Object System.Net.WebClient
            $wc.Encoding = [System.Text.Encoding]::UTF8
            $wc.Headers.Add('Authorization', $auth)
            $j = ($wc.DownloadString("https://api.tikhub.io/api/v1/douyin/app/v3/fetch_one_video?aweme_id=$aid") | ConvertFrom-Json)
            if ($j.data.aweme_detail) { $awMap[$aid] = $j.data.aweme_detail }
        } catch {}
    }
}

$mdRows = @()
$mdDescs = @()
$idx = $StartIndex
foreach ($aid in $idList) {
    $num = $idx.ToString("00")
    $idx++
    if (-not $awMap.ContainsKey($aid)) {
        Write-Output "FAIL [$num] $aid : 无元数据"
        continue
    }
    $aw = $awMap[$aid]
    $author = if ($aw.author.nickname) { $aw.author.nickname } else { "未知作者" }
    $fans = [int64]($aw.author.follower_count)
    if ($fans -le 0 -and $aw.author.sec_uid) {
        try {
            $wcp = New-Object System.Net.WebClient
            $wcp.Encoding = [System.Text.Encoding]::UTF8
            $wcp.Headers.Add('Authorization', $auth)
            $pj = ($wcp.DownloadString("https://api.tikhub.io/api/v1/douyin/app/v3/handler_user_profile?sec_user_id=$($aw.author.sec_uid)") | ConvertFrom-Json)
            if ($pj.data -and $pj.data.user -and $pj.data.user.follower_count) {
                $fans = [int64]$pj.data.user.follower_count
            }
        } catch {}
    }
    $digg = [int64]($aw.statistics.digg_count)
    $comm = [int64]($aw.statistics.comment_count)
    $coll = [int64]($aw.statistics.collect_count)
    $shar = [int64]($aw.statistics.share_count)
    $ratio = if ($fans -gt 0) { [Math]::Round($digg / $fans, 2) } else { 0 }
    $durSec = [Math]::Round(([double]$aw.video.duration) / 1000)
    $durStr = "{0}:{1:00}" -f [Math]::Floor($durSec / 60), ($durSec % 60)
    $ori = if ($aw.video.width -ge $aw.video.height) { "横屏" } else { "竖屏" }
    $dt = [DateTimeOffset]::FromUnixTimeSeconds([int64]$aw.create_time).ToLocalTime().ToString("yyyy-MM-dd")
    $desc = ($aw.desc -replace '\r?\n', ' ').Trim()
    $diggW = if ($digg -ge 10000) { "$([Math]::Round($digg/10000,1))w赞" } else { "${digg}赞" }
    $fname = "${num}_$(Sanitize-Name $author 10)_$(Sanitize-Name $desc 14)_${diggW}.mp4"
    $dest = Join-Path $rawDir $fname

    $urls = Collect-StandardUrls $aw
    $res = Try-DownloadVerified $urls $dest
    if (-not $res.ok) {
        Write-Output "FAIL [$num] $fname : 未找到可解码 H.264/H.265 流"
        continue
    }
    Write-Output "OK [$num] $fname | $($res.mb)MB | $($res.tag) | codecs: $($res.codecs)"
    $fansStr = if ($fans -ge 10000) { "$([Math]::Round($fans/10000,2)) 万" } else { "$fans" }
    $diggStr = if ($digg -ge 10000) { "$([Math]::Round($digg/10000,2)) 万" } else { "$digg" }
    $mdRows += "| **$num** | ``$fname`` | $dt | $durStr $ori | $author | $fansStr | $diggStr | **$ratio** | $comm | $coll | $shar | ``$($res.codecs)`` ($($res.mb)MB) |"
    $mdDescs += "- **$num**（``https://www.douyin.com/video/$aid``）：``$desc``"
}

$metaPath = Join-Path $ProjectDir "00_metadata.md"
$today = (Get-Date).ToString("yyyy-MM-dd HH:mm")
if ($AppendMetadata -and (Test-Path $metaPath)) {
    $existingMeta = Get-Content -Raw -Encoding UTF8 $metaPath
    $marker = "## 原视频完整文案与官方标签"
    $pos = $existingMeta.IndexOf($marker)
    if ($pos -ge 0) {
        $before = $existingMeta.Substring(0, $pos).TrimEnd()
        $after = $existingMeta.Substring($pos).TrimEnd()
        $metaContent = $before + "`n" + ($mdRows -join "`n") + "`n`n" + $after + "`n" + ($mdDescs -join "`n") + "`n"
    } else {
        $metaContent = $existingMeta.TrimEnd() + "`n" + ($mdRows -join "`n") + "`n`n$marker`n" + ($mdDescs -join "`n") + "`n"
    }
} else {
    $metaContent = @"
# 对标视频原始后台元数据（自动采集：$today）

| 编号 | 本地文件名 | 发布日期 | 时长 & 画幅 | 作者 | 粉丝数 | 点赞数 | 赞粉比 | 评论 | 收藏 | 转发 | 校验编码 |
| :--- | :--- | :--- | :--- | :--- | ---: | ---: | ---: | ---: | ---: | ---: | :--- |
$($mdRows -join "`n")

## 原视频完整文案与官方标签
$($mdDescs -join "`n")
"@
}
[System.IO.File]::WriteAllText($metaPath, $metaContent, (New-Object System.Text.UTF8Encoding($false)))
Write-Output "`n已同步写入元数据：$metaPath"
