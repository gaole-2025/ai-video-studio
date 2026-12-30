# Seedance 2.0 CCD 卡片机 / 早期数码美学提示词库

> 覆盖 2000s 早期数码卡片机 CCD 传感器质感、Y2K 复古数码、千禧怀旧美学。  
> 含 CCD 偏色高光溢出、直闪生硬阴影、低像素噪点涂抹、日期水印、低动态范围死黑死白等完整参数。  
> 对应参考库：§8 §10 §12 §29 §31 §47 §57 §59

---

## 目录

1. 核心语法公式
2. 机型与基础质感
3. CCD 偏色与高光溢出（Bloom / Color Cast）
4. 直闪、生硬阴影与红眼
5. 低像素噪点与涂抹感
6. 日期水印与机内字符
7. 白平衡偏移（偏紫 / 偏青）
8. 夜拍涂抹、拖影与慢门
9. 低动态范围：死黑死白
10. 镜头与光学特征
11. Y2K 千禧美学场景
12. 节奏与多镜结构
13. 音频层
14. 完整模板示例
15. 负向约束（必加）

---

## 1. 核心语法公式

```
[早期数码机型] + [CCD偏色与高光溢出] + [噪点与涂抹] + [闪光/光线]
+ [白平衡偏移] + [低动态范围] + [日期水印] + [Y2K场景] + [负向约束]
```

**示例拼装：**
```
Shot on an early-2000s point-and-shoot digital compact camera with a small CCD sensor,
slightly purple-magenta white balance cast, highlights blooming and clipping to pure white,
low resolution with visible luminance noise smearing fine detail,
harsh direct on-camera flash, orange date stamp in the lower-right corner.
Y2K millennium aesthetic, low dynamic range with crushed blacks.
No clean modern smartphone look, no high dynamic range, no sharp detail.
```

---

## 2. 机型与基础质感

### 入门卡片机（家用消费级，2001–2006）

```
Shot on an entry-level consumer digital compact camera, circa 2003.
2 to 4 megapixel small CCD sensor, soft plasticky image quality,
slightly oversharpened JPEG edges, muted then suddenly oversaturated colors,
visible compression artifacts in flat areas like sky and skin.
The look of family photos taken on a cheap point-and-shoot.
```

### 中端紧凑数码机（CCD 旗舰，2004–2008）

```
Shot on a mid-range CCD compact camera, circa 2005.
4 to 6 megapixel sensor, punchy contrasty rendering,
characteristic CCD color signature — saturated reds and warm skin,
clean only at base ISO, noise rising fast in shadows.
The "CCD look" prized for its crisp daylight colors and creamy highlight rolloff into clipping.
```

### 翻盖/超薄卡片机（Y2K 时尚单品，2003–2007）

```
Shot on an ultra-slim metallic point-and-shoot, the fashionable Y2K gadget look.
Tiny CCD sensor, aggressive in-camera processing,
slightly artificial saturated colors, smeared low-light detail,
the small fixed zoom lens producing soft corners and barrel distortion.
A status-symbol camera carried in a sequined handbag.
```

### 早期数码 DV / 拍照手机过渡（最低画质，2000–2005）

```
Shot on a very early low-resolution digital device — a 0.3 to 1.3 megapixel
camera phone or budget toy digital camera. Extreme softness,
heavy color blotching, posterized gradients, severe JPEG blocking,
image barely resolves features. The lo-fi extreme of millennium digital capture.
```

### 早期 DSLR（CCD 单反过渡感，2002–2006）

```
Shot on an early CCD digital SLR, circa 2004.
6 megapixel CCD sensor, cleaner than a compact but still period-correct:
limited dynamic range, highlights clipping abruptly,
a slightly cool-neutral color science with crunchy contrast.
The look of early prosumer digital photography before CMOS took over.
```

---

## 3. CCD 偏色与高光溢出（Bloom / Color Cast）

### CCD 高光溢出（Blooming / Smear）

```
CCD highlight blooming — bright light sources and specular highlights
bleed and spread into surrounding pixels, soft glowing halos around
windows, bulbs, and reflections. Highlights clip abruptly to pure white
with no rolloff. The characteristic overflow of charge across a CCD sensor.
```

### 垂直涂抹拖光（Vertical Smear）

```
Vertical CCD smear — a bright point light source produces a vertical
streak of light running up and down through the entire frame,
a clean column of glow above and below the highlight.
The unmistakable artifact of CCD sensors pointed at the sun or bright lamps.
```

### 整体偏色（Global Color Cast）

```
Overall CCD color cast — the whole image carries a subtle tint,
either a cool magenta-purple bias or a warm yellow-green skew,
not a deliberate grade but the native rendering of cheap sensor and processing.
Skin tones slightly off, whites never perfectly neutral.
```

### 高饱和"数码味"色彩（Punchy Digital Color）

```
Aggressively saturated in-camera color — reds and blues pushed hard,
greens turning slightly electric, the artificial punchy look of
early digital JPEG processing. Vivid but slightly crude,
colors that feel "digital" rather than natural.
```

### 紫边色散（Purple Fringing）

```
Strong purple fringing — high-contrast edges, especially backlit branches,
railings, and bright outlines, are haloed with a purple-violet chromatic
aberration. A telltale flaw of small early-digital lenses and sensors.
```

---

## 4. 直闪、生硬阴影与红眼

### 直闪生硬正面光（Harsh Direct Flash）

```
Harsh direct on-camera flash — flat frontal light blasting the subject,
foreground overexposed and shiny, background falling abruptly to darkness.
The bright pop of a built-in flash with no diffusion,
the classic snapshot look of a party photo at night.
```

### 闪光硬投影（Hard Flash Shadow）

```
Hard-edged flash shadow — a sharp dark outline cast directly behind
the subject onto a nearby wall, crisp and unflattering.
The signature of a small on-camera flash close to the lens axis.
```

### 红眼效应（Red-Eye）

```
Red-eye effect — the subject's pupils glow bright red from the flash
reflecting off the retina, the unmistakable artifact of direct flash
close to the lens. Period-correct and uncorrected, as it appeared straight from the camera.
```

### 闪光过曝皮肤反光（Flash Hotspot）

```
Flash hotspot on skin — foreheads, noses, and cheeks render shiny
and overexposed, a bright greasy highlight where the flash bounces off oily skin.
Faces slightly washed out, an unretouched amateur snapshot quality.
```

### 闪光衰减黑背景（Flash Falloff）

```
Flash falloff to black — light intensity drops off rapidly with distance,
the subject brightly lit, anything two meters behind sinking into pure black.
The depth-compressed look of an underpowered built-in flash at night.
```

---

## 5. 低像素噪点与涂抹感

### 亮度噪点（Luminance Noise）

```
Low-resolution luminance noise — a fine gritty noise across shadows
and midtones, not organic film grain but the digital static of a small
CCD sensor at modest ISO. Fixed and slightly blocky per frame,
sitting on top of the image rather than within it.
```

### 色噪斑块（Chroma Noise Blotch）

```
Chroma noise — random blotches of red, green, and blue speckle
in dark areas, color noise clustering in shadows and underexposed regions.
The colorful digital grain of early sensors pushed beyond their comfort zone.
```

### 降噪涂抹（Noise-Reduction Smear）

```
Noise-reduction smearing — aggressive in-camera processing wipes out
fine detail, turning grass, hair, and textures into a soft waxy smudge.
Detail dissolves into painterly mush, the "watercolor" artifact
of early JPEG denoising. Faces lose pore-level detail.
```

### 低分辨率块状（Pixelation / Blocking）

```
Low resolution and JPEG blocking — visible 8x8 compression squares
in smooth gradients, posterized banding in skies, soft mushy edges.
The image lacks fine detail, everything slightly soft and digital.
A small file straight off a memory card.
```

### 过锐边缘光环（Oversharpening Halo）

```
In-camera oversharpening — bright and dark halos outlining
high-contrast edges, an artificial crispness that exaggerates contours
while the underlying detail remains low-resolution.
The crunchy over-processed look of cheap digital JPEG engines.
```

---

## 6. 日期水印与机内字符

### 橙色日期水印（Orange Date Stamp）

```
Orange-yellow date stamp burned into the lower-right corner of the frame,
seven-segment digital font reading a date like "2003 07 21",
slightly glowing against the image, a touch overexposed.
The classic timestamp of early digital and film point-and-shoot cameras.
```

### 时间戳变体（Timestamp Variants）

```
Timestamp variants:
"'03 7 21"        — short year, orange digits, corner placement
"2004-08-15 21:43" — date and 24-hour time, white or orange font
"JUL 21 2003"     — month abbreviation style
Always low-res, blocky seven-segment or dot-matrix digits, slightly blooming.
```

### 机内屏显字符（On-Screen Display）

```
On-screen camera display characters faintly visible —
a small battery icon, a flash symbol, or "REC" indicator
in a corner, low-resolution white or green pixelated glyphs.
The overlay of an early digital camera's live view burned into the shot.
```

---

## 7. 白平衡偏移（偏紫 / 偏青）

### 偏紫品红白平衡（Magenta-Purple Bias）

```
Magenta-purple white balance cast — whites and neutrals lean toward
a cool pinkish-violet, the characteristic auto white balance error
of early CCD cameras under mixed or fluorescent light.
A subtle purple wash over the entire image.
```

### 偏青蓝白平衡（Cyan Bias）

```
Cyan-teal white balance shift — the image skews slightly cool and green-blue,
shadows turning teal, the imperfect color science of cheap sensors.
Skin tones rendered a touch pale and lifeless.
```

### 钨丝灯偏橙（Tungsten Orange Fail）

```
Failed tungsten white balance — indoor shots under household bulbs
render heavily orange-yellow, the camera unable to correct the warm light.
Faces glowing amber, whites turned cream. The unmistakable warmth
of an early auto-white-balance struggling indoors.
```

### 荧光灯偏绿（Fluorescent Green Cast）

```
Fluorescent green color cast — under office or convenience-store lighting,
the whole image takes on a sickly green tint, skin tones turning waxy,
whites going green-gray. The period-correct failure of CCD cameras
under fluorescent tubes.
```

### 混合光色温冲突（Mixed Light Conflict）

```
Mixed lighting color conflict — warm tungsten and cool window light
in the same frame, the camera splitting the difference and getting both wrong:
one half of the image orange, the other half blue, an unbalanced amateur look.
```

---

## 8. 夜拍涂抹、拖影与慢门

### 慢门手抖拖影（Slow-Sync Motion Blur）

```
Low-light slow shutter blur — the camera drops to a long exposure in dim
conditions, hand-held movement smearing everything into soft motion trails,
ghosted double edges around moving subjects. Light sources stretch into streaks.
The shaky blur of a night photo without flash.
```

### 闪光后慢门拖光（Flash + Drag Trails）

```
Flash with shutter drag — the subject frozen sharply by the flash burst,
while ambient lights smear into glowing trails behind them from the long
ambient exposure. Bright streaks of color trailing across a dark frame.
The chaotic energy of a nightclub or party snapshot.
```

### 夜景重噪涂抹（Night Noise Smear）

```
Night noise smear — in low light the CCD pushes ISO and noise reduction
together, producing heavy color speckle smeared into soft waxy blobs.
Detail collapses, faces turn into smooth featureless masks,
dark areas full of colored static. The grimy texture of an early-digital night shot.
```

### 点光源拖尾（Light Streak Trails）

```
Point light sources streaking — street lamps, neon, and headlights
drag into wavy glowing lines from camera shake during a long exposure,
each light a smeared ribbon of color across a dark frame.
```

### 红眼+夜景过曝混合（Night Flash Chaos）

```
Night flash chaos — harsh foreground flash, red-eye, a bright overexposed
subject, and a pitch-black background with smeared ambient light trails
at the edges. The unmistakable look of a 2 a.m. party photo on a CCD compact.
```

---

## 9. 低动态范围：死黑死白

### 高光死白剪切（Clipped Highlights）

```
Clipped highlights with no detail — bright skies, white shirts, and windows
blow out to pure flat white with a hard clipping edge, no gradation,
no recoverable detail. The narrow highlight headroom of a small CCD sensor.
```

### 阴影死黑（Crushed Blacks）

```
Crushed black shadows — dark areas plunge to solid black with no shadow detail,
abrupt and inky, swallowing anything underexposed. The low dynamic range
of early digital sensors that can't hold both highlights and shadows.
```

### 高对比硬调（Crunchy Contrast）

```
Crunchy high contrast — the tonal range is compressed and harsh,
midtones squeezed between blown highlights and blocked shadows,
a hard punchy look with little subtlety. The contrasty default rendering
of early CCD JPEG processing.
```

### 天空过曝无层次（Blown Sky）

```
Blown-out white sky — outdoor daytime shots render the sky as a flat
featureless white patch, the camera exposing for the subject and
sacrificing all highlight detail above. The classic dynamic-range
limitation of point-and-shoot digital.
```

### 逆光剪影崩溃（Backlight Failure）

```
Backlight failure — facing a window or the sun, the subject falls into
a near-black silhouette while the background clips to white,
the sensor unable to bridge the gap. An unflattering, period-accurate
exposure error of automatic point-and-shoot metering.
```

---

## 10. 镜头与光学特征

### 小型变焦镜软角（Soft Compact Zoom）

```
Small fixed-zoom compact lens — sharp-ish in the center, noticeably soft
and smeared in the corners, mild barrel distortion at wide angle.
Low micro-contrast, a slightly hazy plasticky rendering typical
of a tiny multi-element zoom on a consumer camera.
```

### 镜头眩光与雾化（Veiling Flare）

```
Cheap-lens veiling flare — pointing toward bright light produces a low-contrast
milky haze washing over the frame, weak ghosting, reduced color saturation.
The uncoated-feeling flare of an inexpensive compact lens.
```

### 微距畸变近摄（Macro Mode Look）

```
Macro mode close-up — extreme close focus with strong barrel distortion,
shallow but harsh depth of field, the subject sharp and slightly bulging,
background a smeared digital blur. The "flower and food" macro snapshot look.
```

### 数码变焦劣化（Digital Zoom Degradation）

```
Digital zoom degradation — the image is cropped and upscaled in-camera,
producing blocky pixelation, smeared detail, and amplified noise.
A soft, mushy, low-resolution magnified frame. The quality penalty
of using digital rather than optical zoom.
```

### 自动对焦失焦（AF Hunting Miss）

```
Autofocus miss — the contrast-detect AF locks on the wrong plane,
leaving the subject slightly soft while the background is sharp,
or everything mildly out of focus. The hit-or-miss focusing of
an early point-and-shoot in low light.
```

---

## 11. Y2K 千禧美学场景

### 千禧家庭聚会（Millennium Party）

```
Y2K party scene — a 2003 living-room gathering, harsh direct flash,
red-eye, glittery outfits, a chunky CRT TV in the background,
oversaturated CCD colors, orange date stamp in the corner.
The exact texture of a digital photo from a millennium birthday party.
```

### 翻盖手机与早期科技（Gadget Aesthetic）

```
Early-2000s tech aesthetic — flip phones, frosted translucent plastic gadgets,
beaded curtains, inflatable furniture, metallic silver surfaces and chrome,
shot on a low-res CCD with punchy color and slight magenta cast.
The nostalgic Y2K consumer-electronics mood.
```

### 商场/便利店荧光夜（Mall / Konbini）

```
Y2K mall and convenience store interior under green fluorescent light,
glossy tiled floors, neon signage, vending machines,
the CCD rendering a sickly green-cyan cast, clipped highlights on the lights,
noise rising in the shadows. The liminal millennium retail glow.
```

### 卧室自拍镜像（Bedroom Mirror Selfie）

```
Y2K bedroom mirror selfie — camera held up to a mirror, flash blasting back
as a bright blown-out star burst in the glass, posters and fairy lights
on the wall, slightly soft low-res image, magenta white balance,
date stamp visible. The nostalgic self-portrait of the early digital era.
```

### 城市夜游霓虹（Neon Night-Out）

```
Y2K urban night-out — city street with neon and shop signs,
flash on the foreground subject, ambient light smearing into trails,
CCD vertical smear streaking from the brightest signs,
oversaturated digital color, deep crushed blacks.
The grimy energetic texture of a 2004 night photo.
```

---

## 12. 节奏与多镜结构

### 标准 Y2K 卡片机多镜模板（3镜）

```
3 shots, 15 seconds total, 4:3 aspect ratio for period authenticity.

Shot 1 (0–5s): Wide snapshot on an early-2000s CCD compact,
harsh direct flash, oversaturated color, orange date stamp,
slightly soft low-resolution image, handheld and casual.

Shot 2 (5–11s): Medium shot, magenta white balance cast,
clipped highlights, visible luminance noise in shadows,
the point-and-shoot framing slightly crooked.

Shot 3 (11–15s): Close-up with flash hotspot and red-eye,
noise-reduction smear on skin, crushed black background.
CCD compact aesthetic consistent across all three shots.
```

### 日夜对比结构（双场景）

```
2 shots, day and night, unified by the early-digital CCD look.

Shot 1 (DAY): Outdoor on a CCD compact, blown-white sky,
punchy saturated colors, soft corners, date stamp in corner.

Shot 2 (NIGHT): Same subject, harsh flash, red-eye, crushed blacks,
ambient light smearing into trails, heavy night noise.
The unmistakable contrast of point-and-shoot day versus night.
```

### 节奏控制说明

```
Pacing — the rhythm of casual snapshots: brief, candid, slightly unstable.
Handheld framing drifts and tilts, occasional motion blur between moments,
no smooth cinematic moves. The energy of someone clicking off photos
at a party, each frame a quick imperfect grab rather than a composed shot.
```

---

## 13. 音频层

```
CCD/Y2K 卡片机对应的音频特征（diegetic 音效）:

Camera focus beep + shutter click — 卡片机对焦提示音与电子快门声
Flash capacitor whine             — 闪光灯充电的高频蜂鸣
Memory card write blip            — 存储写入的电子提示音
Low-bitrate MP3 / ringtone        — 早期 MP3 与单音/和弦铃声质感
CRT TV hum                        — 背景 CRT 电视的高频底噪
Camcorder motor + tape hiss       — 早期 DV/磁带录音的机械与底噪
Crowd chatter, slightly muffled   — 派对人声，经廉价麦克风轻微失真
```

### 写法示例

```
Audio: the electronic two-tone focus beep and synthetic shutter click of
a digital compact camera, the faint high-pitched whine of the flash capacitor
charging, party chatter slightly muffled and distorted by a cheap built-in
microphone, a chunky CRT television humming in the background.
The acoustic signature of the early-2000s digital snapshot.
```

---

## 14. 完整模板示例

### 示例 A — Y2K 千禧派对（室内夜间直闪）

```
Shot on an early-2000s consumer digital compact camera with a small CCD sensor,
circa 2003, 4:3 aspect ratio. Indoor living-room party at night.
Harsh direct on-camera flash blasting the foreground, subjects shiny and slightly
overexposed, hard flash shadows on the wall behind, red-eye in several faces.
Background falling abruptly into crushed black. Magenta-purple white balance cast.
Oversaturated punchy CCD color, visible luminance noise in shadow areas,
noise-reduction smearing fine detail. Orange seven-segment date stamp "2003 07 21"
in the lower-right corner. A chunky CRT TV glows in the background.
Audio: electronic shutter click, flash capacitor whine, muffled party chatter.
No clean modern smartphone look, no high dynamic range, no skin retouching.
```

### 示例 B — 早期数码日间街拍（户外过曝）

```
Shot on a mid-range CCD compact camera, circa 2005, 4:3 ratio.
Daytime city street, bright overcast sky. The sky blows out to flat featureless
white with hard clipping, no highlight detail. Punchy saturated CCD colors,
crunchy high contrast, soft mushy corners from the cheap zoom lens,
mild barrel distortion. Purple fringing on backlit railings and signs.
Slightly magenta white balance. Low-resolution image with in-camera oversharpening
halos on edges. Handheld and casual, framing slightly crooked.
Date stamp in the corner. Highlight blooming around chrome reflections.
Audio: street ambience, distant traffic, an electronic focus beep.
No HDR, no recovered highlight detail, no sharp clean modern rendering.
```

### 示例 C — 城市夜游霓虹（慢门拖影）

```
Shot on an ultra-slim Y2K point-and-shoot with a tiny CCD sensor, circa 2004,
4:3 ratio. Urban night street with neon shop signs. Harsh flash freezes the
foreground subject with red-eye and a flash hotspot, while ambient neon smears
into glowing colored trails behind from the slow shutter drag.
Vertical CCD smear streaks up and down from the brightest signs.
Deep crushed blacks swallow the unlit areas, point lights blooming and clipping.
Heavy night noise, colored chroma speckle in the shadows, detail smeared into waxy blobs.
Cyan-magenta white balance confusion under mixed neon and tungsten light.
Date and time stamp in the corner. Audio: nightlife chatter, distant bass,
the synthetic shutter click and flash whine of a compact camera.
No clean low-noise night mode, no high dynamic range, no smooth modern denoising.
```

---

## 15. 负向约束（必加）

```
No clean modern smartphone look
No high dynamic range / no HDR
No recovered highlight or shadow detail (keep blacks crushed, whites clipped)
No sharp high-resolution detail (keep it low-res and soft)
No natural film grain (this is digital noise, not organic grain)
No flattering soft diffused lighting (flash must be harsh and direct)
No accurate neutral white balance (keep the magenta / green / cyan cast)
No beauty filter, no skin smoothing retouch, no red-eye correction
No cinematic color grade, no LUT, no controlled lighting
No wide dynamic range sensor look, no CMOS smoothness
The noise must be digital and fixed, the smear from in-camera JPEG processing —
not added film grain, not a vintage film simulation
```

---

*CCD 卡片机库：15个分类，覆盖机型/偏色溢出/直闪红眼/噪点涂抹/日期水印/白平衡/夜拍拖影/低动态范围/Y2K场景全维度。*
