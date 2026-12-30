# Seedance 2.0 VHS录像带美学提示词库

> 覆盖 VHS / Betamax / Mini-DV / U-matic 全磁带格式，含扫描线、磁带故障、跟踪错误、时间戳水印等完整参数。  
> 对应参考库：§8 §9 §10 §57 §59

---

## 目录

1. 核心语法公式
2. 磁带格式选择
3. 扫描线与分辨率
4. 磁带故障系统
5. 色彩特征
6. 时间戳与叠加信息
7. 帧率与时间质感
8. 镜头与摄像机特征
9. 复制世代损耗
10. 场景与年代锚定
11. 音频层
12. 完整模板示例
13. 负向约束（必加）

---

## 1. 核心语法公式

```
[磁带格式] + [扫描线密度] + [磁带故障类型] + [色彩特征]
+ [时间戳/叠加] + [帧率] + [摄像机特征] + [年代锚定] + [负向约束]
```

**示例拼装：**
```
VHS camcorder footage, 240 horizontal lines resolution,
slight tracking error causing horizontal noise bands,
washed-out colors with boosted saturation on primary colors,
white timestamp in upper-right corner, 30fps interlaced,
1990s home video aesthetic.
No HD quality, no digital cleanup.
```

---

## 2. 磁带格式选择

### VHS（最标志性，1976–2000s）

```
VHS format — 240 horizontal lines resolution,
4:3 aspect ratio, interlaced scan, 30fps (NTSC) or 25fps (PAL).
Colors bleed slightly across edges, luminance and chrominance
separation visible on high-contrast boundaries.
The format of home videos, rental tapes, and late-night television.
```

### Betamax（比VHS更清晰，但少见）

```
Betamax format — slightly higher resolution than VHS (250 lines),
better color accuracy, same 4:3 format.
Less common dropout pattern, slightly cleaner image,
but same interlaced scan artifacts and color bleed.
```

### U-matic（专业广播级，1970s新闻）

```
U-matic broadcast format — 340 lines, professional quality,
the format of 1970s–80s news broadcast and corporate video.
Cleaner than VHS but unmistakably analog,
the specific quality of live television of that era.
```

### Mini-DV（2000s过渡格式）

```
Mini-DV digital video format — 500 lines resolution,
better than VHS but with distinct digital compression artifacts.
Blocky macroblocking during fast movement,
color slightly flat compared to film, the format of
early 2000s indie films and home video.
```

### Hi8 / Video8（小型便携，1980s–90s）

```
Hi8 camcorder format — 400 lines, consumer 8mm tape,
compact camera aesthetic with slight fisheye from built-in lens,
decent color but with typical analog noise in shadows,
the format of holiday videos and amateur documentaries.
```

---

## 3. 扫描线与分辨率

### 扫描线密度描述

```
240 lines (VHS标准)
— 写法: 240-line horizontal resolution, individual scan lines
  visible on close inspection, image has a textured grid quality,
  fine detail (hair, fabric texture) merges into tone

480i interlaced (标准清晰度，隔行扫描)
— 写法: 480i interlaced video — horizontal combing artifacts
  visible on moving edges, fine lines shimmer with
  interlaced flicker, the specific motion quality of analog TV

Scan line visibility (扫描线可见)
— 写法: individual horizontal scan lines visible,
  especially in bright areas, the image has a
  venetian-blind structure at full resolution

Resolution rolloff (边缘分辨率下降)
— 写法: image resolution falls off toward frame edges,
  center is the sharpest area, corners are soft and slightly distorted
```

### 隔行扫描梳状伪影（Interlace Combing）

```
Interlace combing artifacts — fast-moving subjects
show horizontal double-edges, like a comb pattern
on the leading edge of motion. The two fields of the
interlaced frame misalign on moving subjects.
Most visible on hands gesturing quickly, walking legs,
anything with rapid lateral movement.
```

---

## 4. 磁带故障系统

### 跟踪错误（Tracking Error）— 最标志性

```
Tracking error — horizontal noise bands drift slowly
upward through the frame. The VCR heads are not
perfectly aligned with the tape tracks.
Bands are approximately 10-20% of frame height,
appear as horizontal stripes of static/snow,
move at a consistent rate from bottom to top of frame.
```

### 磁带掉落（Dropout）

```
Tape dropout — small white horizontal streaks flash
across the frame for 1-3 frames. The magnetic oxide
has worn off the tape in that section.
Dropouts cluster in damaged areas — 2-5 per second
during heavily worn sections, rare in well-preserved tape.
```

### 色彩出血（Color Bleeding）

```
VHS chroma bleed — color information bleeds horizontally
beyond the edge of colored objects.
A red object has a smeared red halo to its right,
a white title on a dark background has color fringes.
The result of VHS's limited chroma bandwidth.
```

### 磁带磨损静电雪花

```
Tape wear static — random white specks scattered across
the frame, density increases with tape damage.
In heavily worn sections, the image partially dissolves
into snow — signal overwhelmed by noise.
```

### 磁头污染（Head Clog）

```
Head clog — a section of the image goes entirely to static/snow
for 1-2 seconds before recovering. The VCR heads are partially
obstructed. The effect is intermittent and unpredictable.
```

### 帧率不稳定（Frame Roll）

```
Frame roll — the image briefly loses vertical sync,
rotating or rolling upward before the VCR's sync circuit
catches and stabilizes. The horizon line of the image
appears to slide upward then snap back into place.
```

### 色彩闪变（Color Flash）

```
Color flash — momentary shift in overall color temperature
lasting 1-3 frames. The entire image briefly goes warmer
or cooler before returning to normal.
An artifact of the VCR's automatic color control circuit.
```

### 磁带末端（End-of-Tape）

```
Near end-of-tape artifacts — image quality degrades as
the tape reaches its final minutes: increased noise,
dropout frequency increases, color saturation decreases,
the image periodically breaks up into static.
```

---

## 5. 色彩特征

### VHS色彩系统

```
VHS color palette:
— Boosted saturation on primary colors (red, blue)
— Slightly desaturated midtones and skin tones
— Luminance and chroma bleed creating color halos
— Black level not true black — lifted to dark gray
— White slightly blue-biased (cool white balance)

写法:
VHS color rendering — primary colors appear slightly
oversaturated while skin tones are flat and slightly greenish,
blacks are lifted to a murky gray, whites have a cool blue bias.
The palette of a world seen through a magnetic tape.
```

### 饱和度过度（Consumer Color Processing）

```
Consumer video color processing — the camera's automatic
color circuits boost saturation artificially,
especially in bright outdoor settings.
Green grass is hyper-saturated, blue sky almost neon,
while shadow areas lose color entirely.
```

### 白平衡漂移（Auto White Balance Hunt）

```
Auto white balance hunting — the camera's AWB circuit
searches for neutral color in the scene.
As subject moves from shade to sunlight, the image
briefly shifts dramatically warm then corrects to cool.
The transition lasts 1-2 seconds and is never smooth.
```

### 色彩噪点（Chroma Noise）

```
Chroma noise in shadows — dark areas of the image show
colored speckle: green and magenta blotches randomly
distributed in the darkness, shifting frame-to-frame.
Not the organic grain of film but the cold digital noise
of an analog system pushed past its limits.
```

---

## 6. 时间戳与叠加信息

### 标准时间戳

```
White timestamp in upper-right corner — year/month/day and time
displayed in the camera's built-in font.
Format: DD/MM/YYYY  HH:MM:SS
The timestamp is perfect in its mundanity —
it says exactly when this moment was captured
and could not care less about aesthetics.
```

### 录像机计数器

```
VCR counter display — tape counter visible in corner,
counting up from 000 in the camera's LCD font,
a secondary timecode that means nothing outside
this specific tape and VCR combination.
```

### 录制指示灯

```
REC indicator — a red dot or "REC" text blinks in
the upper-left corner, confirming the camera is recording.
In some cameras this is always visible; in others
it appears only for the first few seconds.
```

### 电池电量指示

```
Battery indicator — a battery icon in the corner shows
remaining charge. As tape progresses, the indicator
may drop from full to two-thirds to one bar,
adding a documentary timeline to the footage.
```

### 手写标题卡（Family Video Style）

```
Hand-titled recording — at the start of the clip,
a card written in marker on paper is filmed:
"Christmas 1994" or "Summer Holiday — Greece"
in a child's or parent's handwriting.
The paratextual frame of home video.
```

---

## 7. 帧率与时间质感

### 30fps NTSC（北美标准）

```
30fps NTSC video — the temporal cadence of American
home video and television. Motion is smooth but
has the specific "video" quality distinct from film.
```

### 25fps PAL（欧洲标准）

```
25fps PAL format — slightly slower temporal cadence
than NTSC, the standard of European home video.
Motion appears marginally different, particularly in
footage transferred between systems.
```

### 长时间模式（EP/LP Mode，品质降低）

```
Long-play EP mode — tape speed reduced to fit 6 hours
on one cassette. Image quality degrades: more noise,
worse color, increased dropout frequency.
The quality sacrifice of maximum recording time.
```

---

## 8. 镜头与摄像机特征

### 内置变焦镜头（Consumer Zoom）

```
Consumer zoom lens — the camera's built-in optical zoom
creates barrel distortion at wide end and
softer image at telephoto end.
The specific perspective of consumer camcorder optics:
a slight fish-eye at standard position,
compression at full zoom.
```

### 自动对焦摇摆

```
Consumer autofocus hunting — the camera's AF system
searches when the subject moves toward or away from camera.
The image goes slightly soft, then sharp, then slightly soft again
as the motor finds focus. The search takes 0.5-1.5 seconds.
```

### 自动曝光

```
Consumer auto-exposure — the camera adjusts exposure
as the subject changes brightness.
Walking from shadow to sunlight causes a brief
overexposure before the iris closes.
The AGC (automatic gain control) adds visible noise
in low light conditions.
```

### 内置麦克风方向性

```
Built-in microphone — picks up zoom motor noise during
optical zooming, handling noise when camera is repositioned,
wind noise as a low-frequency rumble in outdoor settings.
No directional control — records all room sound equally.
```

---

## 9. 复制世代损耗

### 第一代（原始录制）

```
First-generation recording — the tape directly from the camera.
Best quality achievable for the format, noise at minimum,
color at maximum accuracy. This is the source tape.
```

### 第二代（VHS对VHS复制）

```
Second-generation VHS dub — copied from one VCR to another.
Image quality noticeably reduced: grain increases,
color saturation drops, contrast compresses.
Dropout frequency may increase from original.
```

### 第三代以上（严重损耗）

```
Third-generation or later VHS copy — each generation
compounds the quality loss. Image is soft and noisy,
colors are significantly desaturated, blacks are gray,
fine detail has dissolved into smeared tone.
The tape that was copied from a copy of a copy.
```

### 广播传输劣化

```
Broadcast transmission artifacts — footage that passed
through broadcast encoding and decoding:
additional compression artifacts, slightly soft edges,
the specific quality loss of live television capture.
```

---

## 10. 场景与年代锚定

### 1970s（U-matic广播/早期家庭录像）

```
1970s video aesthetic — U-matic or early consumer formats,
heavy chroma noise, limited color range,
the brown-orange palette of 70s television,
slightly unstable sync, earth-tone clothing and interiors.
```

### 1980s（VHS黄金年代）

```
1980s VHS home video — peak VHS era,
neon color palette, high-waisted fashion visible,
saturated primaries typical of 80s consumer video processing,
dramatic zoom moves by amateur operators,
the home video of weddings, birthday parties, Christmas mornings.
```

### 1990s（录像带成熟期）

```
1990s camcorder footage — Hi8 or VHS-C,
slightly better quality than 80s but same analog character,
the family vacation, school play, backyard barbecue.
Colors slightly more accurate, but all the analog
artifacts remain. The decade before digital cameras.
```

### 2000s早期（Mini-DV过渡）

```
Early 2000s Mini-DV — the last gasp of tape formats,
better resolution than VHS but with distinct digital
compression artifacts, the home video of the transition era.
Slightly clinical compared to VHS, slightly warm compared
to later digital video.
```

### 广播新闻（1980s–90s电视新闻）

```
1980s–90s news broadcast aesthetic — U-matic or Betacam,
professional but still analog, the on-location news report,
camera operator reacting to events in real time,
reporter speaking to camera in the field,
the specific quality of television news that once felt authoritative.
```

---

## 11. 音频层

```
VHS录像带对应音频特征:

VHS linear audio track hiss   — 线性音轨底噪（高频嘶声）
Automatic gain control pump   — AGC自动增益抽吸感
Built-in mic handling noise   — 摄像机机身振动入麦
Zoom motor whine              — 变焦马达声
Wind rumble on built-in mic   — 室外风噪（无定向性麦克风）
Room tone bleed               — 所有室内声音等量录入
TV audio bleed                — 背景电视机声音
Family conversation offscreen — 画外家庭成员说话声
```

### 写法示例

```
Audio: the recording has the characteristic hiss of
VHS linear audio tracks, the AGC circuit briefly
pumping up between sentences to fill silence with noise.
Handling noise when the camera operator repositions.
All room sounds recorded with equal weight —
the television in the next room as loud as the subject.
No directional control, no post-processing.
```

---

## 12. 完整模板示例

### 示例 A — 1990s 家庭录像（生日派对）

```
VHS camcorder footage, 240 horizontal lines,
4:3 aspect ratio, 30fps NTSC interlaced.
Interior birthday party, bright overhead fluorescent and
practical lamps creating mixed color temperature.
Consumer auto white balance shifting between warm and cool.
White timestamp upper-right: 14/03/1994  16:42:07
Slight tracking error — horizontal noise band drifting upward.
Occasional tape dropout — white horizontal streaks.
Boosted primary color saturation, lifted black levels.
Camera operator zooms in awkwardly during cake cutting.
Audio: room noise, children's voices, off-camera adult conversation,
AGC pumping between loud moments and near-silence,
built-in mic hiss constant beneath everything.
No HD quality, no digital cleanup, no stabilization.
```

### 示例 B — 1980s 广播新闻（外景报道）

```
U-matic broadcast video, 340 horizontal lines,
4:3 aspect ratio, 25fps PAL.
Outdoor location report, harsh midday sun causing
auto-exposure to slightly underexpose the reporter's face.
Chroma noise visible in shadow areas.
Lower-third graphic: station logo + reporter name in
period-appropriate broadcast graphic design.
Wind noise on directional microphone — intermittent low rumble.
Camera operator holds static, occasional slight reframe.
The specific quality of on-location television news
before satellite uplink compression.
No noise reduction, no digital cleanup.
```

### 示例 C — 2000s Mini-DV 独立电影

```
Mini-DV format, 500 horizontal lines,
16:9 widescreen (letterboxed if 4:3 sensor),
30fps, slight digital compression artifacts.
Blocky macroblocking during fast camera movement.
Colors slightly flat compared to film,
skin tones slightly orange from indoor tungsten light.
Handheld camera, student film aesthetic,
the specific quality of a $800 consumer camera
being used to tell a story that costs nothing.
Audio: location sound, no ADR, natural room reverb,
the recording quality of a camera's built-in mic
held 2 meters from the subject.
No color grading. No digital noise reduction.
```

---

## 13. 负向约束（必加）

```
No HD resolution, no 4K, no digital clarity
No digital noise reduction or cleanup
No modern color grading
No digital stabilization
No sharp edges — VHS is inherently soft
No true black — VHS blacks are gray
No film grain — VHS has electronic noise, not silver grain
No modern lens optics
Maintain 4:3 aspect ratio unless specifically using widescreen format
No clean audio — always some form of tape hiss or room noise present
```

---

*VHS录像带美学库：13个分类，覆盖格式/扫描线/磁带故障/色彩/时间戳/年代全维度。*
