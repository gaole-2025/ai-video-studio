# Camera–Emotion Sync

**The camera is the emotional double of the focal character.** Camera movement, lens, and duration must be chosen by the character's emotional state — not by what looks "cinematic." Anger gets nervous handheld. Calm gets smooth handheld breathing. Shock freezes. This is the most-violated rule in AI video; correct it explicitly in every prompt.

## 1. Movement-to-emotion map

| Focal character emotion | Camera type | How to write it in Chinese |
|---|---|---|
| **Anger / rage / tension / on edge** | Handheld breathing, **jittery, unstable** — broken breath rhythm, visible vertical/horizontal twitches. Small amplitude, irregular rhythm. | `摄影机不安、紧张——画面有较明显的呼吸式漂移、上下微抖、左右轻摆。手持摄影，画面带有不规则的呼吸节奏。禁稳定器。` |
| **Calm / control / confidence** | Handheld breathing, **smooth** — steady breath, regular micro-amplitude. | `摄影机平稳、流畅、克制——只剩下极细微的、规律的呼吸式微动。手持摄影但呼吸感极微。禁稳定器。` |
| **Sadness / vulnerability** | Handheld, **slow, low** — lower breath frequency, slight downward camera drift. | `摄影机缓慢、低位手持——呼吸节奏放慢，画面有极轻微的下沉感。` |
| **Shock / revelation** | Static + slow push-in or pull-out — sharp freeze at start, then very slow movement. | `镜头开始严格静止——0.5秒后开始极缓慢推进/拉远（push-in/pull-out），整段移动距离不超过15厘米。` |
| **Action** | 60fps, 180° shutter — clear motion, motion blur within shutter range only. | `60fps流畅运动，180°快门运动模糊，禁止超出快门范围的拖影。` |
| **Physical impact / collision (shove, punch, body slam into someone)** | Handheld unstable *at the exact frame of contact* — a jolt synced to impact, not generic shaking. ⚠️**Jolt magnitude must scale with the striker's actual physical strength** — a frail/elderly/surprise shove gets a small, quick flinch-jolt (the camera reacts to the *surprise*, not to physical force); a strong/trained striker gets a large, hard jolt. Before impact: normal handheld breathing. At impact: one jolt/flinch in the direction of the hit, sized to match the striker. After impact: unstable jittery handheld (elevated adrenaline), does not return to calm. | 弱力量/意外冲撞：`⚠️撞击瞬间摄影机小幅度猛然一颤——不是被冲击力带动，而是被"这一下完全没料到"的意外感带动，画面轻微朝[方向]闪动一次，随即转入慌乱不安手持。` 强力量撞击：`⚠️撞击瞬间摄影机猛然一震——如同镜头本身被撞击的冲击力带动，画面在接触的那一帧发生一次明显的、方向性的甩动（向[方向]甩一下），随即摄影机进入比撞前更剧烈的不安手持。` 两种情况均：禁稳定器，禁匀速运镜。 |
| **Final beat / verdict** | 0.3–0.5 sec top-shot freeze — directly from above, time stops. | `严格正上方俯拍（top-shot）。0.3-0.5秒freeze frame。所有人物位置冻结。时间静止。` |

## 2. Emotional arcs within a single shot

If emotion **changes** across one continuous take (e.g., Roko goes from rage → controlled), the camera changes synchronously. Write it explicitly in phases:

```
⚠️镜头开始（步骤①②阶段，Roko怒气）：摄影机⚠️明显手持、不安、紧张——画面有明显的呼吸式漂移、上下微抖、左右轻摆。

⚠️随Roko情绪逐步缓和（步骤③④⑤）：摄影机的不安⚠️逐渐减弱——呼吸式漂移幅度变小，左右晃动减少，画面开始稳定。

⚠️镜头结尾（步骤⑥⑦，Roko稳定）：摄影机⚠️变得平稳、流畅、克制——只剩下极细微的、规律的呼吸式微动。
```

Tie each camera phase to a numbered acting beat (① ② ③ ...) so the model knows when in the take to transition.

## 3. Lens selection

| Use | Lens | Aperture |
|---|---|---|
| Extreme tight emotional close-up (forehead-to-chin fills frame) | **85mm** or **100mm** | F1.4 |
| Mid dialogue, two-shot | **50mm** | F2.0 – F2.8 |
| Wide / establishing | **35mm** | F4 – F5.6 |
| Insert / detail of object | **50mm** or **85mm** with focus lock on object | F1.4 |
| Macro (pores, droplets, fabric) | **45mm macro** | F2.8 |

**Forbid optical distortion** in every prompt that uses a wide or fast lens:
```
禁桶形畸变、禁枕形畸变、禁鱼眼效果、禁广角变形，画面线条必须笔直，构图平整。
```

**Bokeh / shallow DOF** for tight inserts and emotional close-ups — use F1.4 and lock focus:
```
⚠️焦平面严格锁定在 [object/character] 上——绝对禁止焦点漂移、绝对禁止 rack focus、绝对禁止 autofocus 跳变。
```

## 4. Dolly / track moves

For very slow dolly (insert / device close-up), specify **exact distance and time**:
```
整个7秒内摄影机后移总距离仅约10-15厘米。速度慢到几乎察觉不到。禁zoom变焦，禁突然推拉。
```

Never write `zoom`. Always write physical camera movement (`dolly`, `track`, `crane`, `push-in`, `pull-out`).

## 5. Shot duration rules + calculation method

### Reference table

| Shot type | Duration |
|---|---|
| Hard cut intro / flash establishing (split-second wide) | **0.3 – 0.5 sec** |
| One dialogue line, mid-length | **3 – 7 sec** |
| Reaction without words (with emotional arc) | **5 – 10 sec** |
| Insert / wide / freeze | **0.3 – 2 sec** |
| Emotional close-up with full arc (5–7 numbered beats) | **8 – 15 sec** |

### How to calculate prompt duration

Do NOT use a fixed default duration. Calculate each prompt's duration from its content, with a maximum of 30 seconds:

**Step 1 — Dialogue time**
Read every line of dialogue aloud (or subvocalize) at natural pace. That reading time IS the dialogue duration. Reference:
- ≤4 Chinese characters: ~1–1.5 sec
- 5–10 characters: ~2–3 sec
- 11–20 characters (with pauses): ~3–5 sec
- >20 characters: time the actual read, usually 5+ sec

**Step 2 — Action time**
Mentally perform every physical action described. The time it takes to actually do it = the action duration. Never compress action time below the physical minimum.

**Step 3 — Emotional buffer**
Add 1–2 sec for any emotional reaction, pause before line, or post-line hold. Do NOT overlap this with dialogue time.

**Step 4 — Sum and cap**
Add all durations. Round up to nearest whole second. Cap at 30 seconds. Minimum 5 seconds per prompt. Preserve any user-provided group totaling 30 seconds or less as one prompt; do not proactively split it unless the user explicitly requests separate groups.

**Step 5 — Declare in footer**
End every prompt with: `[calculated]秒。21:9。`

### Multi-shot internal time allocation
Declare each shot's duration in its header:
```
【镜头1】（0.5秒）  ← flash establishing
【镜头2】（5秒）   ← dialogue CU
【镜头3】（4秒）   ← reaction CU
```
Footer = sum: `10秒。21:9。`

## 6. Common patterns — copy-paste templates

### 6.1 Extreme tight close-up of dialogue (85mm, F1.4)

```
机位：⚠️85mm（或100mm）长焦，⚠️F1.4极浅景深，⚠️[Character]⚠️严格的极致大特写（strictly extreme tight close-up）——构图严格"额头到下巴填满画幅"，[Character]的脸⚠️必须占据画面绝大部分。
⚠️⚠️⚠️摄影机⚠️严格手持，全程明显的呼吸式漂移和微动——⚠️真实摄影师贴身跟拍的呼吸感、心跳感。⚠️摄影机⚠️主动跟随[Character]的脸部运动——头部任何细微的转动、抬起、下沉、目光移动，摄影机都微微跟随调整构图。
摄影机位置：[east/west/south/north of character].
背景：⚠️完全虚化为模糊色块和柔光斑——所有细节都强烈散焦。
动作：[step-by-step micro-beats].
⚠️⚠️⚠️微表演细节（actor performance micro-beats）：
- ...
```

### 6.2 Insert on prop (focus-locked)

```
机位：50mm/85mm 大光圈定焦，⚠️F1.4极浅景深，⚠️焦平面从镜头第1帧到最后1帧严格锁定在[object]上——绝对禁止焦点漂移、rack focus、autofocus跳变。
⚠️清晰度规则：画面中⚠️只有[object]绝对清晰锐利，所有其他元素强烈散焦虚化为模糊色块和柔光斑（heavy bokeh）——背景永远模糊。
摄影机[angle].⚠️⚠️⚠️dolly out运动幅度极小：整个X秒内总位移仅约10-15厘米——速度慢到几乎察觉不到。禁zoom，禁突然推拉。
```

### 6.3 Wide / establishing flash (split-second)

```
机位：35mm广角，全景/远景（wide shot / establishing shot）。⚠️持续时间⚠️严格约0.3-0.5秒（split-second flash establishing shot——只是瞬间空间定位的闪现，不是完整构图镜头）。整体空间构图——[positions of all key elements].
动作：[moment]——⚠️0.3-0.5秒后⚠️立刻硬切（hard cut）到镜头2——无过渡、无淡出、无停留。
```

### 6.4 Top-shot freeze finale

```
【镜头 N (last)】
机位：严格正上方俯拍（top-shot）。0.3-0.5秒freeze frame。
背景：严格匹配[location].
动作：所有人物位置冻结。时间静止。
```

## 7. Forbidden moves

- `禁zoom变焦` — physical camera movement only
- `禁稳定器` (no stabilizer) — handheld means handheld breathing must be visible
- `禁抖动（除手持呼吸感）` — no shake outside of intentional handheld breathing
- `禁过度运动` — don't oversell the camera move; if the script is intimate, the camera is intimate

## 8. Dialogue duration — mandatory calculation rule

**Never assign a duration shorter than the physical time required to deliver the line.**

Step-by-step:
1. Read the dialogue line aloud at natural pace (or subvocalize with pauses)
2. Add pre-line beat: swallow, inhale, posture shift (~1-2 sec)
3. Add post-line beat: hold gaze, breath release (~1-1.5 sec)
4. Any moderately long line containing two or more phrases/clauses, or taking more than 2 seconds to read naturally, receives at least 3 uninterrupted seconds of speech
5. Build the shot as parallel timeline layers: dialogue/audio, speaker gesture/performance, camera, other characters, and background activity
6. For compatible layers occurring at the same time, use the longest layer as the interval duration (`max`), not their sum. Add only mutually exclusive, causally sequential, or explicitly consecutive beats
7. Pre-line and post-line beats remain sequential unless the prompt explicitly stages part of them during another compatible layer

Common traps:
- A line with mid-sentence pauses (ellipsis, dashes) ALWAYS runs longer than it looks on paper
- Emotional lines (fear, grief, rage) need 20-30% more time than neutral delivery
- Never force a moderately long line into 2 seconds by accelerating, swallowing words, or truncating audio
- Do not serialize every visible action. Dialogue may overlap with the speaker's gestures, pointing, walking, facial performance, stable background activity, other characters' independent reactions, and camera movement that keeps the speaking face and focus locked
- Do not overlap actions that are physically incompatible or causally sequential (for example: pick up an object before throwing it; inhale before speaking; fall before standing up)

Concurrent timing example:
```
【第4—7秒】守卫完整说出台词（3秒）。
【第4—7秒，与台词同时】守卫抬臂指路；其他守卫维持秩序；人群持续进入巷道。
→ 此阶段总时长为3秒，不是3秒台词+3秒动作=6秒。
```

Example:
"Okay, okay — I give up. Just… hear me out. Something BIG is about to happen…"
- Pre-line (swallow + nervous smile + raise hands): 2 sec
- "Okay, okay —" + pause: 1 sec
- "I give up." + pause: 1 sec  
- "Just… hear me out." (拉长): 1.5 sec
- "Something BIG is about to happen…" + emphasis on BIG: 2 sec
- Post-line hold: 1.5 sec
→ Minimum shot duration: 9 seconds. Never 3 seconds.
