# Seedance 2.0 GoPro运动相机提示词库

> 覆盖运动相机完整参数：超广角鱼眼畸变、防抖特性、极限运动POV、第一视角叙事。  
> 对应参考库：§5 §8 §14 §44 §59

---

## 目录

1. 核心语法公式
2. 视角类型系统
3. 超广角光学特征
4. 防抖与稳定性
5. 运动类型专项
6. 安装位置词库
7. 速度感系统
8. 色彩与曝光特征
9. 水下/极端环境
10. 音频层
11. 完整模板示例
12. 负向约束（必加）

---

## 1. 核心语法公式

```
[安装位置] + [超广角视场角] + [稳定性状态]
+ [运动类型] + [速度感描述] + [鱼眼畸变程度]
+ [色彩特征] + [音频环境] + [负向约束]
```

**示例拼装：**
```
GoPro Hero chest-mounted, 170-degree ultra-wide fisheye.
Electronic image stabilization active — smooth despite body impact.
Mountain biking downhill: rocks, roots, steep grade.
Hands on handlebars in foreground, trail rushing toward camera.
Heavy barrel distortion at frame edges.
Vivid color processing, slight overexposure in sky.
Wind noise dominant on built-in microphone.
```

---

## 2. 视角类型系统

### 第一人称POV（头盔/胸前）

```
First-person POV — camera mounted at head or chest level.
The world is seen from the subject's perspective.
Their hands are partially visible at bottom frame.
Head movement = camera movement.
The viewer inhabits the subject's body.
The most immersive action camera position.
```

### 第三人称跟随（安装在设备上）

```
Third-person follow — camera mounted on the vehicle or equipment,
facing back toward the rider/user.
Subject's face visible, their world visible behind them.
We see them experiencing the experience.
Combines the intimacy of close-up with the context of environment.
```

### 环境视角（前置/侧置）

```
Environment-forward POV — camera mounted facing forward
from a vehicle or equipment. The subject is not in frame —
only what they are moving through.
Pure environment immersion: the trail, the wave, the road.
The world approaching at speed with no human reference point.
```

### 俯视安装（杆状延伸臂）

```
Overhead selfie-stick POV — camera on an extension arm
above and slightly in front of the subject.
Subject visible in lower frame, environment surrounding.
The "above looking down at yourself" perspective.
Background visible in all directions.
```

---

## 3. 超广角光学特征

### 标准超广角（170度视场角）

```
Ultra-wide 170-degree field of view —
extreme barrel distortion: straight lines at frame edges bow outward.
Vertical lines at corners lean away from center.
The horizon curves slightly.
Close foreground objects (hands, handlebars) are disproportionately large.
Distant elements are disproportionately small.
Everything fits in the frame — but nothing looks quite right.
```

### 鱼眼畸变（最大广角）

```
Maximum fisheye distortion — the barrel distortion at its most extreme.
The frame is a circle of vision.
Architecture curves. Horizons arc.
The world as seen through a water drop.
The specific aesthetic of wide-angle action cameras
that has become its own visual language.
```

### 线性模式（矫正畸变）

```
Linear (distortion-corrected) mode — the camera's software
removes barrel distortion, rendering straight lines straight.
The result: still very wide, but without the fisheye curve.
Less "GoPro aesthetic," more "normal wide angle."
Edges are soft from the correction algorithm.
Useful when the distortion would be too distracting.
```

---

## 4. 防抖与稳定性

### 电子防抖（HyperSmooth）

```
Electronic image stabilization — the camera's EIS crops
the sensor slightly and uses digital processing
to compensate for camera movement.
Result: smooth footage from a camera experiencing
significant physical impact or vibration.
The specific smoothness of action footage
that shouldn't be smooth — the stabilization fighting the chaos.
```

### 无防抖（原始晃动）

```
No stabilization, raw camera movement — every impact,
every vibration, every body movement transferred directly
to the image. The camera shakes with the body.
The raw physicality of the activity.
Used when the chaos is the point.
```

### 防抖失效（极端动作后的漂移）

```
EIS struggling at limits — during extreme impacts
or very fast lateral movements, the stabilization
cannot fully compensate. The frame briefly shifts,
then corrects — a visible "catch" in the otherwise smooth footage.
The physical reality asserting itself against the processing.
```

---

## 5. 运动类型专项

### 山地自行车下坡

```
Mountain bike downhill POV — helmet-mounted camera.
Handlebar tops visible at bottom frame.
Trail surface rushing toward camera: rocks, roots, drops.
The trail makes decisions faster than thought.
The camera captures what the eye cannot process in real time.
Speed ramp: normal speed through technical sections,
real-time conveying the decision velocity.
```

### 冲浪

```
Surfing POV — board-mounted or body-mounted.
Water surface at extreme proximity.
The wave face vertical to camera-left or right.
Spray across lens (water drops on housing).
The roar of the wave, the tube if barreled.
In the barrel: walls of water on three sides,
the exit: a circle of light ahead.
```

### 跳伞

```
Skydiving POV — helmet-mounted camera.
The exit: airplane door, then freefall.
The earth below: 4000 meters, abstract pattern.
The horizon visible all around — no single ground reference.
The wind: 200km/h, shaking the stabilization's limits.
Other skydivers nearby: falling at the same speed, floating.
The parachute opening: a sudden dramatic deceleration.
```

### 滑雪/单板

```
Skiing/snowboarding POV — helmet or chest mount.
Powder spray at face level.
Trees passing at close proximity.
The moguls or terrain features approaching at speed.
The chairlift: the slow opposite of the descent.
```

### 攀岩

```
Rock climbing POV — chest or helmet mount.
The rock face at arm's length — texture, hand holds.
Looking down: the rope, the belayer shrinking below.
Looking up: the route continuing above.
The slow deliberate progress interrupted by reaches and holds.
```

### 摩托车/ATV

```
Motorcycle/ATV POV — handlebar or helmet mount.
Handlebars and instrument cluster in lower frame.
The road or trail at high speed.
Vehicle vibration transmitted to image at idle and low speed.
EIS compensating partially for highway vibration.
```

---

## 6. 安装位置词库

```
Helmet top mount        — 头盔顶部，俯视角度，接近鸟瞰
Helmet front mount      — 头盔正面，接近眼平高度
Chest mount             — 胸前，略低于视线，手臂可见
Wrist mount             — 腕部，极低视角，地面可见
Handlebar mount         — 车把，前向，手部可见
Seatpost/frame mount    — 车架，跟拍骑手或环境
Hood/dash mount         — 车头/仪表台，驾驶视角
Surfboard nose mount    — 冲浪板头部，前向水面视角
Bite mount（口含）      — 口部固定，手部解放，自由运动
Pole/selfie stick        — 延伸杆，俯视/侧视灵活
Suction cup (vehicle)   — 吸盘，安装于任意光滑表面
Underwater housing      — 防水壳，水下30m以内
```

---

## 7. 速度感系统

### 速度渐变（GoPro标配）

```
GoPro speed ramp — normal speed through setup or approach,
then: the key moment in slow motion (120fps → 24fps = 5× slow),
then: return to normal or time-lapse speed.
The GoPro's standard narrative device:
time context → slow moment → continue.
```

### 延时（Timelapse）

```
Timelapse mode — long duration compressed.
An hour of hiking in 30 seconds.
The landscape changes: light shifts, clouds move,
the athlete moves through the environment at superhuman pace.
Used for transitions, establishing shots, environmental context.
```

### 超慢动作（高帧率细节）

```
240fps slow motion — extreme slow: 10× slower than normal.
Water drops off a helmet are individual sculptures.
A landing impact reveals the tire deformation.
Powder spray off a ski tip: crystalline architecture.
The physics of sport made visible at human perceptual speed.
```

---

## 8. 色彩与曝光特征

### GoPro色彩系统（饱和鲜艳）

```
GoPro Vivid color profile — boosted saturation,
increased contrast, slightly crushed shadows.
The sky is very blue. The vegetation is very green.
Snow is very white. The world is saturated.
The aesthetic of adventure footage designed to look exciting.
```

### 过曝天空（高动态范围限制）

```
Blown sky in GoPro — consumer action cameras struggle
with high dynamic range scenes: sky exposed correctly
means foreground underexposed, vice versa.
The characteristic GoPro sky blowout:
the sky goes white-gray while subjects below are correct.
A natural artifact of small-sensor action cameras.
```

### 自动曝光过渡

```
Auto exposure transition — moving from bright exterior
to shaded interior causes the camera to re-expose.
A brief overexposed-to-underexposed transition:
the image bleaches white then slowly recovers.
A natural action camera artifact in variable light conditions.
```

---

## 9. 水下/极端环境

### 水下POV

```
Underwater GoPro — in housing to 40m depth.
Water gives the image a blue-green cast.
Caustic light patterns dance on the seafloor.
Air bubbles rising from the diver visible.
Sound: the muffled, pressure-modified audio of underwater.
Color: warm tones (red, orange) disappear first with depth,
leaving blue-green monochrome at depth.
```

### 雨中/雪中

```
Rain or snow on lens — water drops on the port
create soft blobs that partially obscure the image.
In rain: the drops accumulate, distort, clear in the wind.
In snow: flakes land and melt, briefly blurring.
The lens is part of the action environment.
```

### 极端温度

```
Cold weather — condensation on the lens housing
from breath or temperature differential.
The image briefly fogs then clears.
Battery performance reduced in cold:
the camera's recording might end abruptly.
```

---

## 10. 音频层

```
GoPro内置麦克风音频特征:

Wind noise at speed           — 速度产生的风噪（主导音效）
Motor/engine vibration        — 机械设备的振动传导至麦克风
Impact sounds amplified       — 碰撞通过设备传导的音效
Breathing (exertion)          — 运动呼吸声（胸前安装尤其明显）
Water/spray on housing        — 水花打在防水壳上的声音
Crowd/environment at action   — 运动环境的背景声
Gear/equipment sounds         — 装备声音（扣具/拉链/车声）
```

### 写法示例

```
Audio: the GoPro's built-in microphone captures everything and discerns nothing.
The wind at 60km/h dominates: a constant roar
that overwhelms individual sounds.
Through the roar: the tire on gravel,
the impact of a jump landing,
the grunt of exertion.
No stereo separation. All sound from one direction.
The acoustic signature of going too fast.
```

---

## 11. 完整模板示例

### 示例 A — 山地车下坡POV

```
GoPro Hero, helmet front mount, 170-degree FOV, linear mode.
Downhill mountain bike trail: steep, rocky, technical.
Handlebars at bottom frame, trail surface rushing toward camera.
EIS active: smooth despite root and rock impacts.
Occasional brief stabilization catch on large hits.

Speed: real-time, conveying the actual decision velocity.
At a large drop: brief 120fps slow-mo as bike leaves the ground —
the moment of flight extended. Snap back to real-time on landing.

Vivid color profile: forest green, brown dirt, blue sky flashes.
Sky slightly overexposed in gaps through the trees.
Audio: wind roar, tire on dirt, impact of landing,
the breath of someone working at limit.
No music. No stabilization beyond the camera's EIS.
```

### 示例 B — 冲浪管道（水下入管）

```
GoPro Hero, board nose mount, 170-degree FOV.
Surfing in tube: the wave has formed a barrel.
Camera position: inside the tube looking out toward the exit.
The exit: a circle of light ahead and to the right.
Wave face on the left: moving green wall.
Water surface below: board moving across it.
Spray coming off the lip visible at top frame.
Blue-green color cast from water.
Water drops on lens from spray — soft blobs clearing and returning.
Audio: the roar of the barrel, water on housing,
the hollow thunder of the wave.
```

---

## 12. 负向约束（必加）

```
No traditional cinematography framing
No telephoto compression — GoPro is always ultra-wide
No shallow depth of field — action cameras have deep focus
No tripod-locked static shots
No professional lighting setups
No color grading that removes the vivid action cam aesthetic
Maintain ultra-wide distortion unless linear mode is specified
No clean audio — action camera microphones always capture ambient noise
The camera shares the physical experience — stabilization helps but doesn't hide it
```

---

*GoPro运动相机库：12个分类，覆盖视角类型/超广角特征/防抖/运动专项/安装位置/速度感/色彩/极端环境全维度。*

---

## 14. GoPro画质特征词汇系统

| 参数 | 效果 | 写法关键词 |
|------|------|----------|
| 超广角 (170°) | 强桶形畸变，近大远小极端 | `extreme fisheye distortion, barrel distortion` |
| 线性模式 | 去除桶形，但仍比常规广角宽 | `GoPro linear mode, corrected but still wide` |
| 4K 60fps | 高清高帧，可慢动作 | `4K 60fps, sharp, smooth, optional slow-mo` |
| 超视角 (SuperView) | 比170°更极端，垂直拉伸 | `SuperView stretched aspect ratio` |
| 防抖 (HyperSmooth) | 电子防抖，画面稳定但有裁切 | `HyperSmooth stabilized, slightly cropped` |
| 裸机水下 | 色偏绿/青，无防水壳畸变 | `bare GoPro underwater, cyan color cast` |

---

## 15. 完整模板示例

### 示例 A — 冲浪POV
```
GoPro Hero mounted on surfboard nose, 170° super wide lens.
Extreme fisheye distortion — the surfer's feet and board edge bow outward at frame corners.
Point-of-view perspective: the ocean stretching ahead, the wave rising behind.
The board rises and plunges with the ocean swell — the camera captures every movement.
HyperSmooth partially active — significant motion remains, the sea is too dynamic to stabilize.
The ocean water occasionally covers the lens — a brief blurred obstruction, then clarity.
Color: slightly warm from the waterproof housing. Greens vivid. Sky saturated blue.
Diegetic: the sound of water, the board on the wave, wind across the lens port.
No music — the ocean provides the rhythm.
Constraints: no stable compositions, no telephoto, maintain the fisheye throughout.
```

### 示例 B — 自行车下坡POV
```
GoPro mounted on helmet front, linear mode (no fisheye correction).
Trail descending through forest — the path comes at the camera.
Branches on both sides, the trail narrowing and widening, obstacles approached and passed.
HyperSmooth engaged — but significant jolts from the trail surface still register.
The frame bounces with the terrain.
The speed: visible through the rate at which the trail is consumed.
Color: natural outdoor light, filtered through the forest canopy — dappled and variable.
Diegetic: the specific sound of the bike on gravel, breathing, the forest ambient.
The camera captures what the rider sees but amplified: the rush, the proximity of obstacles.
Constraints: no stabilized smooth camera motion, the trail dictates the motion.
```

### 示例 C — 水下鱼眼
```
GoPro in waterproof housing, underwater, shallow reef, 5 meters.
170° super wide lens: the reef extends in all directions to the curved frame edges.
The domed port of the housing creates its own optical distortion — the water behind
appears closer than it is, the underwater world compressed into the wide field.
Color: GoPro housing shifts toward green/cyan at this depth, auto-white balance fighting it.
Fish appear in the foreground corner — very close, then dart away.
The fisheye makes nearby fish appear enormous, distant reef appears small and far.
The horizon: the water surface visible above as a bright rippled ceiling.
HyperSmooth is useless underwater — the camera drifts with currents.
Constraints: no telephoto, maintain fisheye underwater distortion throughout.
```

---

## 14. 音频层系统

### GoPro音频特征

| 音频特征 | 描述 | 推荐写法 |
|---------|------|---------|
| 风噪 | 高速时强烈风切声 | `wind noise overwhelming at high speed, natural at rest` |
| 防水壳水声 | 水下或水上的滤波效果 | `housing water filter muffling high frequencies` |
| 冲击震动 | 动作碰撞传入麦克风 | `physical impact registered in audio, vibration through housing` |
| 呼吸声 | 剧烈运动时的喘息 | `heavy breathing audible, the effort of the activity` |
| 自然现场音 | 运动环境的真实音 | `authentic on-location ambient: mountain wind, water, crowd` |

---

## 15. 完整模板示例

### 示例 A — 极限滑雪POV
```
GoPro POV, mounted on helmet, extreme ski run.
Ultra-wide angle (170°): ski tips visible at bottom of frame.
The mountain ahead: the extreme perspective distortion making the slope
steeper-looking than it is — the hallmark of GoPro mountain shots.
Speed: 60km/h+ — the snow rushing beneath, trees blurring on both sides.
The camera bobs with each turn: natural head movement through the mount.
Gloves appear at frame edges as poles are planted.
Bright overcast mountain light: even illumination on the snow, no harsh shadows.
Digital stabilization: slightly smoothed but not cinema-smooth.
Diegetic: wind noise overwhelming at speed, skis carving on snow,
breathing audible as the run demands effort, occasional shout.
Constraints: no cinema-quality stabilization, no anamorphic lens look,
no telephoto compression — this is wide, close, immediate.
```

### 示例 B — 水下视角
```
GoPro underwater, waterproof housing, snorkeling or shallow diving.
Ultra-wide angle creates dramatic fish-eye underwater perspective.
The dome port corrects for water refraction — surfaces appear normal.
The diver's hands visible in the lower frame edges reaching forward.
Coral reef or ocean floor below, the surface above refracting light.
Caustic light patterns on the reef and on the diver's suit.
The blue-green water column between diver and surface.
Marine life: fish passing close due to the wide angle.
Stabilization: water acts as natural stabilizer — smoother than land footage.
Diegetic: underwater: the muffled world, own breathing amplified, water flow.
Constraints: no telephoto, no narrow field of view,
no surface-world color temperature (water absorbs red),
no conventional cinema aesthetics — this is immersive first-person.
```

### 示例 C — 自行车城市骑行
```
GoPro chest-mounted, urban cycling, peak hour.
Ultra-wide angle from chest height: handlebars visible at frame bottom.
Hands on bars visible at lower edges.
The city from the cyclist's height and perspective:
slightly higher than pedestrians, lower than cars.
Weaving through traffic: the camera bobs with potholes and turns.
Digital stabilization reducing but not eliminating the motion.
The frame rocks with each decisive turn.
Stop lights: the camera slows and holds. Then acceleration again.
Diegetic: wind at cycling speed, traffic, occasional horn,
the sound of tires on different surfaces — asphalt, cobblestone, wet road.
Constraints: no cinema framing, no static shots,
the movement is the content — the city experienced through motion.
```

---

## 14. 完整模板示例

### 示例 A — 极限运动第一视角
```
GoPro Hero POV, extreme wide angle (170° fisheye equivalent).
Mounted on helmet, first-person perspective of [activity: surfing / skiing / mountain biking].
The horizon tilts dramatically as the subject leans into turns.
The extreme wide angle distorts the environment — speed and proximity amplified.
Natural outdoor light — subject moving through it, no control over lighting.
Barrel distortion most pronounced at frame edges.
Electronic stabilization engaged — the horizon is steadier than pure handheld
but micro-vibrations from activity still present.
Sound design: wind rush, the specific sound of [activity], breathing audible.
No crew, no camera operator — the camera IS the athlete's perspective.
Constraints: no telephoto compression, no shallow depth of field,
everything near and far in sharp focus.
```

### 示例 B — 水下运动追踪
```
GoPro mounted on underwater housing, 4K waterproof mode.
Following a diver or swimmer through shallow reef.
The SuperView mode captures even wider than standard —
the diver's fins visible at the bottom of the frame,
coral extending in all directions to the edge.
Fisheye distortion curves the reef into a bowl shape.
Natural underwater color — blue-green shift, caustic light patterns.
The housing creates a slight vignette at extreme corners.
Sound: muffled water, the bubbles of breathing, distant boat engine.
Constraints: no artificial lighting, no color correction beyond GoPro auto,
maintain the authentic GoPro underwater aesthetic.
```

### 示例 C — 骑行城市跟拍
```
GoPro chest-mounted, cycling through urban environment.
The camera bounces with each bump in the road — no perfect stabilization.
The wide angle shows the full road ahead and the rider's hands on the handlebars.
Traffic, pedestrians, and urban infrastructure at eye level of a cyclist.
The perspective is more intimate than an observer's — we ARE the rider.
Sound: wind, road noise, the specific sound of urban cycling,
traffic sounds dopplering past.
When the rider stops: the camera settles into stillness.
When they move: the bouncing resumes.
The bouncing is the authentic texture of the perspective.
Constraints: no smooth stabilized footage (must show natural GoPro bounce),
no telephoto, no standard frame (must be wide).
```

---

## 15. GoPro参数速查

| 参数 | 典型值 | 效果 |
|------|--------|------|
| 视角 | 170° SuperView | 最大鱼眼，极端沉浸感 |
| 帧率 | 60fps (1080p) | 流畅运动，可2.5x慢动作 |
| 帧率 | 240fps (720p) | 极限慢动作，10x |
| 稳定 | HyperSmooth ON | 显著稳定但仍有质感 |
| 稳定 | HyperSmooth OFF | 原始颠簸，最大真实感 |
| 色彩 | GoPro Color | 饱和，消费级色彩 |
| 色彩 | Flat | 用于后期调色 |
