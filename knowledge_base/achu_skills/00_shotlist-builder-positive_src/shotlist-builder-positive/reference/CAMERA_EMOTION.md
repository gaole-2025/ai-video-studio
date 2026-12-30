# Camera–Emotion Sync

让摄影机跟随焦点角色的情绪。优先保留用户明确的景别、镜位、运动方式、焦距变化、时长与可见动作。下面的表格和时长估算供内部选用。把适用的视角、方向、速度、幅度与触发点写进对应镜头，按用户指定的运动落实限制。按 `AUDIO_CONTROL.md` 在每组分镜前写一次【统一声音】，各镜和独立切镜段分别写声音表演。机位的“呼吸感”描述画面微动。

## 1. Movement-to-emotion map

| Focal character emotion | Camera type | How to write it in Chinese |
|---|---|---|
| 愤怒、紧张、戒备 | 手持，短促且疏密有别 | `紧张手持，画面随急促呼吸上下微颤，间或向左右短促轻摆。` |
| 平静、克制、自信 | 手持，微幅、规律 | `平稳手持，画面随呼吸缓慢起伏，幅度极小。` |
| 悲伤、脆弱 | 低位手持，节奏放缓 | `低位手持，呼吸节奏逐渐放慢，画面轻微下沉。` |
| 震惊、恍然 | 起幅固定，随后按情绪推进或后移，位移上限15厘米 | `起幅静止，角色抬眼的瞬间开始极缓慢推进，至落幅共推进15厘米。` |
| 快速动作 | 60帧，180°快门 | `180°快门，动作轨迹清晰，快速掠过的边缘带短促自然的运动模糊。` |
| 身体碰撞 | 接触前保持手持呼吸感，仅在接触帧沿受力方向颤动一次，强度与实际力量相称 | 意外轻推可写 `接触瞬间，画面朝[方向]短促轻颤一次，随即转入急促手持。` 强力撞击可写 `接触瞬间，画面朝[方向]猛甩一次，随后手持起伏比撞前更剧烈。` |
| 结尾定格 | 用户给出0.3–0.5秒时按原值执行 | `正上方垂直俯拍，人物和环境在落幅同时定格。` |

## 2. Emotional arcs within a single shot

If emotion **changes** across one continuous take (e.g., Roko goes from rage → controlled), the camera changes synchronously. Write it explicitly in phases:

```
步骤①②，Roko怒气上涌，手持画面随呼吸上下微颤，左右短促轻摆。
步骤③④⑤，Roko情绪逐步缓和，手持起伏幅度随之变小，横向轻摆渐缓。
步骤⑥⑦，Roko恢复平静，手持画面保留极细微、规律的呼吸式起伏。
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

广角或大光圈镜头需要校正透视时，可写 `画面边缘的建筑线条保持笔直，人物比例自然。`

道具插入镜头或情绪特写需要锁焦时，可写 `F1.4极浅景深，焦点始终跟随[主体的具体部位]，背景虚化成柔和色块。` 用户指定转焦时，将起始焦点、触发动作、焦点转移方向和目标写在同一镜头内。

## 4. Dolly / track moves

缓慢推拉时交代摄影机移动距离和所用时长。例如 `焦距保持85毫米，摄影机沿光轴用7秒匀速后移约12厘米，焦点跟随戒指刻纹。`

推拉、跟拍、升降等写物理路径。用户指定变焦时写明焦段变化和触发点。

## 5. Shot duration rules + calculation method

### Reference table

下表供估时。依 `SKILL.md` 处理短镜、指定时长与续接镜头，保留用户给出的秒数。

| Shot type | Duration |
|---|---|
| Hard cut intro / flash establishing (split-second wide) | **0.3 – 0.5 sec** |
| One dialogue line, mid-length | **3 – 7 sec** |
| Silent reaction (with emotional arc) | **5 – 10 sec** |
| Insert / wide / freeze | **0.3 – 2 sec** |
| Emotional close-up with full arc (5–7 numbered beats) | **8 – 15 sec** |

### How to calculate prompt duration

Calculate the elapsed time from the actual dialogue and actions. Apply the 30-second limit to each group.

**Step 1 — Dialogue time**
Read every line of dialogue aloud (or subvocalize) at natural pace. That reading time IS the dialogue duration. Reference:
- ≤4 Chinese characters: ~1–1.5 sec
- 5–10 characters: ~2–3 sec
- 11–20 characters (with pauses): ~3–5 sec
- >20 characters: time the actual read, usually 5+ sec

**Step 2 — Action time**
Rehearse each physical action mentally. Allow enough time for the full movement.

**Step 3 — Emotional buffer**
Allow 1–2 seconds for a separate emotional reaction, pre-line pause or post-line hold when needed. Treat explicitly simultaneous reactions as parallel layers under §8.

**Step 4 — Sum and cap**
依第8节按并行取最长、串行相加估时。新估时按主规则使用整数秒，用户指定的短镜头、短组和小数精确保留。单组上限30秒，组内总时长在上限内时按用户分组交付。超出上限按 `PROMPT_DENSITY.md` 处理。涉及调整指定时长，先按 `SKILL.md` Phase 3.1 处理。

**Step 5 — Declare in footer**

按 `SKILL.md` 的末行格式列出总时长。用户指定的画幅、帧率按原要求执行。

### Multi-shot internal time allocation
Declare each shot's duration in its header:
```
【镜头1】（0.5秒）
【镜头2】（5秒）
【镜头3】（4秒）
```
假定首镜由用户指定为0.5秒，本组总时长为9.5秒。

## 6. 镜头正文示例

下例只示范对应镜头的正文，整组按 `SKILL.md` 补齐索引、开头的统一声音及风格、帧率和总时长。对白示例假定用户提供了原句。按本次要求选取声源。

### 6.1 情绪对白大特写

```text
【镜头1】（5秒）
机位：85毫米，F1.4，A左前方平视手持。A的额头至下巴填满画幅，焦点跟随双眼，画面带细微的呼吸式起伏。
前景：A的面部占据整个画幅。
背景：窗边亮部虚化成柔和光斑。
动作：
①A略低着头，嘴角绷紧，视线停在画面右下方。
②A台词：“Are you sure?”
③A抬眼看向画外右侧的B，压低声音试探着问，最后一个词稍微拉长，摄影机随抬头轻微上仰。
④尾音收住，A目光仍停在B身上，下颌稍稍放松。
声音表演：A在抬眼时开口，近距离低声发问。
```

### 6.2 道具特写与锁焦

```text
【镜头1】（7秒）
机位：85毫米定焦，F1.4，斜俯拍，摄影机沿光轴匀速后移约12厘米，焦点始终落在戒指刻纹上。
前景：戒盒边缘位于画面下方，占画面约10%，高度虚化。
背景：窗光落在桌面，反光虚化成暖色光斑。
动作：
①戒指平放在盒内，刻纹清晰。
②随摄影机缓慢后移，戒盒两侧的绒面逐渐进入画幅。
声音表演：本镜全程静音。
```

### 6.3 极短全景

本例假定用户指定0.5秒后切至镜头2。

```text
【镜头1】（0.5秒）
机位：35毫米，平视，固定全景。
前景：路沿横穿画面下方，占画面约10%，高度虚化。
背景：夕阳从街道尽头照入，路口位于右侧。
动作：
①A在画面左侧向右跑，B站在右侧路口，转身看向A。
声音表演：本镜全程静音。
硬切至镜头2。
```

### 6.4 俯拍定格收尾

本例假定用户指定末镜定格0.3秒。

```text
【镜头3】（0.3秒）
机位：35毫米，正上方垂直俯拍，固定全景。
前景：楼梯扶手横在画面下沿，占画面约10%，高度虚化。
背景：天井地砖与两侧台阶受窗光照亮。
动作：
①A和B分列天井左右两侧，相对而立，整幅画面定格。
声音表演：本镜全程静音。
```

## 7. 运镜内部校对

确认镜头语言与动作和情绪相符。手持交代呼吸感的幅度与节奏，固定机位交代构图和人物走位，跟拍交代相对位置和速度，亲密场景用细微移动。只把实际选定的运镜写进镜头。

## 8. Dialogue duration — mandatory calculation rule

**Allow the full natural delivery time, including pauses and emphasis.**

Step-by-step:
1. Read the dialogue line aloud at natural pace (or subvocalize with pauses)
2. Allow for any scripted pre-line beat: swallow, inhale, posture shift (~1-2 sec)
3. Allow for any scripted post-line beat: hold gaze, breath release (~1-1.5 sec)
4. Any moderately long line containing two or more phrases/clauses, or taking more than 2 seconds to read naturally, receives at least 3 uninterrupted seconds of speech
5. Build the shot as parallel timeline layers: dialogue/audio, speaker gesture/performance, camera, other characters, and background activity
6. For compatible layers occurring at the same time, use the longest layer as the interval duration (`max`). Add only mutually exclusive, causally sequential, or explicitly consecutive beats
7. Pre-line and post-line beats remain sequential unless the prompt explicitly stages part of them during another compatible layer

Common traps:
- A line with mid-sentence pauses (ellipsis, dashes) ALWAYS runs longer than it looks on paper
- Emotional lines (fear, grief, rage) need 20-30% more time than neutral delivery
- Reserve the full read time for each line, including the final syllable
- Dialogue may overlap with the speaker's gestures, pointing, walking, facial performance, stable background activity, other characters' independent reactions, and camera movement that keeps the speaking face and focus locked
- Sequence physically incompatible or causally linked actions (for example: pick up an object before throwing it; inhale before speaking; fall before standing up)

Concurrent timing example:
```
【第4—7秒】守卫完整说出台词（3秒）。
【第4—7秒，与台词同时】守卫抬臂指路；其他守卫维持秩序；人群持续进入巷道。
→ 此阶段总时长为3秒。
```

Example:
"Okay, okay — I give up. Just… hear me out. Something BIG is about to happen…"
- Pre-line (swallow + nervous smile + raise hands): 2 sec
- "Okay, okay —" + pause: 1 sec
- "I give up." + pause: 1 sec  
- "Just… hear me out." (拉长): 1.5 sec
- "Something BIG is about to happen…" + emphasis on BIG: 2 sec
- Post-line hold: 1.5 sec
→ Minimum shot duration: 9 seconds.
