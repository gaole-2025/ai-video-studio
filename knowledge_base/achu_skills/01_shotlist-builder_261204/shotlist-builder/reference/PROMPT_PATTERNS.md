# Prompt Patterns

> 输出格式以 SKILL.md「用户提示词格式规则」为准：handle 仅名称/代号与独立一行 `@`，具体画面、连续性与指定声音写进对应镜头，每镜独立写一行“声音表演：”。开头和结尾各写一次简洁的通用声音规则；结尾不重复台词、各镜状态或具体声音清单。

Every Chinese Seedance 2.0 prompt follows the same structural order. Hit every section in sequence; don't skip; don't reorder.

## Structural order

1. **Handle declarations first**: output `【角色】`, then `【场景与关键物品】`; use names/codes and standalone `@` lines only. These two index sections precede the audio policy.
2. **Pre-shot audio policy**: after both handle sections, state the concise group-wide `【统一声音】` rules from [AUDIO_CONTROL.md](AUDIO_CONTROL.md) once, without enumerating shot-specific dialogue or sounds. Do not place it before or between the handle sections.
3. **Per-shot blocks** (`【镜头1】` `【镜头2】` ...) OR a single-shot block. Keep camera, foreground, background and numbered actions. Follow the actions with one mandatory, unnumbered `声音表演：…` line before the cut note, including in silent and continuation shots.
4. **Visual style block** (`风格：...`): include only applicable, group-wide visual and technical directions. Keep specific actions, positions, continuity and sound in their respective shots.
5. **Closing audio rule** (`【最终声音约束】`): briefly restate only group-wide rules; do not list specific dialogue, breaths, effects or shot timing.
6. **Frame rate**: `60帧。`
7. **Closing footer**: `X秒。`, the calculated duration.

Use one brief group-wide audio rule at the beginning and one at the end; specify each shot's permitted sounds in its own `声音表演：…` line. Do not repeat dialogue or summarize shot-by-shot continuity after the shots. Do not add a default ambient soundtrack.

Each prompt group is a standalone video-generation input. Describe its opening positions, pose, gaze and current action directly; do not describe a reaction as hearing a line or event found only in a previous prompt. Do not invent a replay, extra line or flashback to explain the reaction. Continuity between shots inside the same group remains valid when the cause occurs in that group.

## 写作规则补充（Writing Rules）

- **上半身取景写法**：按 SKILL.md 的景别用词规则统一表述，例如：`机位：65毫米，平视，手持，拍摄A的上半身，完整保留头部。` 起幅、落幅与动作中的构图说明保持同一用词。
- **不引用来源**：提示词正文中禁止出现"参考 ACTION_CINEMATOGRAPHY.md"、"参考 LONG_TAKE.md §X"等来源标注——直接写摄影机指令，不注明出处。
- **只声明出场角色**：handle 声明区只包含本提示词实际出现在画面中的角色/场景/道具——不出场的角色一律不声明。
- **关键帧不进入提示词**：不在提示词正文中添加 `图X = @kf_0N` 类型的关键帧 handle——关键帧由制作者在剪辑流程中单独管理。
- **"无剪辑"规则用中文**：单镜头长镜头的负向约束统一用中文写，禁止出现英文原版"no cuts, no edits..."。

---

## Section 1 — Handle 仅作索引，细节写入对应镜头

每个角色、场景或道具的 handle 严格只有两行：名称或角色代号，以及独立一行 `@`。不在名称行或 `@` 下方添加描述、注释、用途解释、参考文件名或编号 handle。

```text
【角色】
A＝Amelia。
@
管家。
@

【场景与关键物品】
学院门口。
@
礼盒。
@
```

### 必要细节的写入位置

- 每条提示词独立声明实际需要参考的主体；镜头正文用用户的角色代号，不重复 handle。
- 人物外貌、发型、服装、情绪与湿发、灰尘等状态：仅在实际需要这些信息的镜头中按需写入动作、前景、背景或内联约束。参考图已清楚的内容不重复扩写。
- 场景建筑、时代、光线、纵深与构图：写入对应镜头的机位或背景，不在场景 handle 下说明。
- 道具数量、材质、尺寸、初始位置、持物与交接：写入出现或操作道具的对应镜头，确保动作连续。
- 空间或姿势参考图：handle 同样只列名称与 `@`；把参考图中可确认的位置、姿态与必要约束写进对应起始镜头，不附“仅作参考”等解释。
- 禁止为补回 handle 描述而另建人物概述、场景说明、道具详情或空间汇总段落。每镜只保留当前所需细节，不机械重复完整说明。

## Section 2 — Universal warnings (top of prompt)

Always declare the shot count and dialogue rules at the top, before the shot blocks:

```
⚠️空间布局 / 人物位置：[reference top-down schema, see SPATIAL_BLOCKING.md]
⚠️对白规则：允许镜外对白及同组内跨切镜连续发声；逐镜只写实际对应的原句片段，标明说话者、听者与声音方位，禁止漏词、重说或无故中断，镜头可拍听者的即时反应。
⚠️本视频严格只有N个镜头——禁止添加额外镜头。
```

The shot-count warning prevents the model from adding spurious cuts.

## Section 3 — Per-shot blocks (multi-shot prompts)

### 时间区间规则

每个镜头头部必须同时标注**镜头序号**和**时间区间**，格式为：

```
【镜头N】【X-Y秒】
```

规则：
- 时间以**整秒**为最小单位——**禁止出现 0.5 / 1.5 / 2.5 等小数秒**
- 区间以全片或本提示词起始点为 0，累计计算（例：镜头1占 3 秒 → `【0-3秒】`；镜头2再占 4 秒 → `【3-7秒】`）
- 极短的闪切（原来写 0.3-0.5 秒的）统一向上取整为 1 秒：`【0-1秒】`

### 镜头内部结构顺序（固定）

每个 `【镜头N】【X-Y秒】` 块内部，**严格按以下顺序**书写：

1. **内容** — 用一两句话概括本镜头画面主体发生了什么（先让读者在脑中建立画面全貌）
2. **机位** — 镜头焦距 + 景别 + 视角（过肩 / 低视角 / 仰视 / 正面等）
3. **前景** — 画面前景有什么 / 是否虚化 / 虚化程度（清晰 / 略虚化 / 高度虚化 / 极度虚化）；⚠️ 必填——若确无前景则明确写「前景：无」，不得省略
4. **背景** — 画面背景有什么 / 是否虚化 / 虚化程度；⚠️ 必填——若背景无特殊内容则写「背景：虚化」，不得省略
5. **摄影机运动** — 手持呼吸 / dolly / 静止 + 情绪同步说明
6. **动作** — 逐步分解的行动节拍（① ② ③ …）；每个步骤内嵌入对应角色的微表演细节（肌肉/眼神/呼吸/体重）和台词；台词格式：「图X开口说——"台词内容"」；微表演细节直接追加在动作描述句末（肌肉/眼神/呼吸/体重），无需任何标注标签；禁止单独列「紫色台词」「微表演细节」「小字体」等任何独立块——那是故事板格式，不属于视频提示词
7. **声音表演** — 动作后单列必填行“声音表演：……”，详见 [AUDIO_CONTROL.md](AUDIO_CONTROL.md)。无指定声音也写“声音表演：本镜全程静音。”

示例：

```
【镜头1】【0-3秒】
内容：图2从画面深处缓步走向正在嘲笑的兽人群，一把抓住其中一个兽人的脑袋，将其猛力抛出画框，彰显力量与暴戾。
机位：50mm，中近景（MCU）/中景（MS），摄影机低视角——图1过肩视角向上拍摄。
前景：图1后脑/肩部轮廓，极度虚化——占画面前景下方，形成过肩框架。
背景：虚化的兽人群体轮廓，高度虚化；图2高大身影为画面视觉重心。
摄影机运动：⚠️明显手持不安——画面有明显的呼吸式漂移和上下微抖。禁稳定器。
动作：
① 图2从远景端缓步行进，脚步有重量感，膝盖微弯，从容沉稳。
② 无预兆地单手抓住最近一名兽人的脑袋，爆发式向右斜前方抛飞——兽人哀嚎出画框。
③ 图2全程目光越过其余兽人，始终锁定在画幅外下方图1方向——从不看被抛出的兽人。
⚠️⚠️⚠️微表演细节（图2——行进 → 抛人 → 锁定）：
① 行进时：目光半眯，眉骨突出形成阴影，鼻翼平静（审视，非愤怒）。
② 抛人瞬间：下颌不动，头部不转——眼神已越过被抛者，先行锁定图1。
③ 停步时：嘴角极微弱地向上提一次——不是笑，是蔑视性审视。
④ 下颌微抬，颧骨肌肉可见收缩，目光从上往下压制性锁定图1。
声音表演：只听见图2抛飞兽人时兽人的一声哀嚎，无对白，其余静音。
⚠️3秒后硬切（hard cut）到镜头2——无过渡、无淡出、无停留。

【镜头2】【3-7秒】（紧接镜头1硬切而来）
内容：图1坐在甲板地面上仰视图2，恐惧神情清晰可见，图2高大身影充满画幅上方。
机位：⚠️85mm长焦，⚠️F1.4极浅景深，图1极致大特写（ECU）。
前景：甲板木质地面及图1按压的双手，清晰——占画面下半部分。
背景：图2双脚/靴底在图1头部上方，略虚化；甲板环境，高度虚化。
摄影机运动：手持轻微呼吸感——比镜头1更稳，恐惧凝固感。禁稳定器。
动作：
① 图1身体微微向后缩，双手不自觉按压地面。
② 目光从图2腰部慢慢抬至图2面部，完成全程仰视。
⚠️⚠️⚠️微表演细节（图1——仰视中的压迫恐惧）：
① 瞳孔轻微扩散，眼白可见增大。
② 喉结上下完成一次吞咽——紧张抑制中。
③ 嘴唇微微分开，但无声——想说话，却被压迫感锁住。
声音表演：本镜全程静音。
```

Each shot block always has:
- **内容** — one-to-two sentence visual summary (FIRST — establishes the scene picture)
- **机位** — lens + aperture + shot type (wide / mid / close / ECU) + angle
- **摄影机运动** (when relevant) — camera move synchronized to emotion
- **动作** — step-by-step action with numbered beats (① ② ③ ...) when there's an arc
- **微表演细节** — performance micro-beats (muscles / eyes / breath / weight), see MICRO_BEATS.md
- **声音表演** — a required standalone line after the actions, even for a silent shot.

For a single-shot prompt (one continuous take, no internal cuts), skip the `【镜头N】` headers and write the same structure as a single block. Prepend with `单镜头（one-shot，无剪辑）。` and add `【0-X秒】` after it.

## Section 4 — Spatial blocking

For any prompt with 2+ characters in frame, declare the spatial relationship explicitly. Write it as a concrete camera description: **摄影机拍摄主体、摄影机位置、摄影机朝向**。

```
⚠️空间布局：
摄影机拍摄主体：图1（A）
摄影机位置：图1（A）正前方，距图1约1.5米，高度与图1视平线齐平
摄影机朝向：正面平视，略向右偏15°
图1（A）站立于甲板中间，面朝远处图2（C）方向（画幅后景虚化中的图2在图1正前方约4米）
```

Use precise distances in meters. Describe camera position relative to the subject (front / behind / side / low angle / high angle). Note who is in focus, who is in bokeh, and any eyeline mismatches the model might get wrong.

**不要在空间布局中写"从图X继承"或引用关键帧编号**——直接描述当前镜头的摄影机位置与人物关系。

## Section 5 — Camera/move direction

Every shot block declares lens + camera move + emotion sync. See [CAMERA_EMOTION.md](CAMERA_EMOTION.md) for the full mapping.

Always specify:
- Lens (in mm)
- Aperture if shallow DOF matters (`F1.4极浅景深`)
- Camera move (handheld呼吸 / dolly / crane / static / push-in / pull-out)
- For handheld, specify the breathing rhythm based on the focal character's emotion
- For multi-shot, every independent shot boundary is a hard cut. `dissolve`, `fade`, `wipe`, match transition, and every other transition effect are forbidden

### Hard-cut-only transition rule

- Append this standalone line to the end of every non-final `【镜头N】` block:
  ```
  ⚠️镜头末尾硬切至镜头N+1——禁止叠化、淡入淡出、擦除及任何转场效果。
  ```
- Never omit the line and never substitute another transition term.
- A continuous one-shot phase such as “后2秒”, a continuous pan/push/crane, or a focus/lens change without a cut stays inside one `【镜头N】` block. Do not insert a hard cut inside that block.
- The final shot has no outgoing hard-cut line.

Forbidden moves are explicit:
- `禁zoom变焦` (no zoom — physical movement only)
- `禁稳定器` (no stabilizer — handheld means handheld)
- `禁焦点漂移` (no focus drift on locked inserts)

## Section 6 — Performance direction

This is the cinematographer's main creative output. Direct emotion as physical micro-events. See [MICRO_BEATS.md](MICRO_BEATS.md) for the full catalog by emotion.

Tactics:
- Eyeline shifts ("目光从@image4方向微微移开向下")
- Breath ("胸腔深深起伏——一次漫长的吸气，然后缓慢呼出")
- Throat/jaw micro-tells ("一次喉结上下吞咽", "颧骨处咬肌慢慢收缩")
- Suppressed emotion as physical resistance ("他在试图忍住——每一块面部肌肉都在对抗涌上来的情绪")
- Eye state ("眼睛逐渐湿润，眼眶积聚泪水使眼球开始泛光")
- Posture/weight ("肩膀低沉下塌", "双臂无力挂在身侧")
- Staged emotional arcs with numbered beats (① ② ③ ④ ⑤ ⑥ ⑦) for complex reaction shots

Every dialogue line gets a pre-line beat, mid-line emphasis cues, and a post-line beat (see MICRO_BEATS.md §4).

## Section 7 — Dialogue rules

### Language rule — American English only

**All dialogue is in American English.** The audience is American English-speaking. Never write dialogue in Chinese. Never directly translate Chinese dialogue — always re-author it as natural American speech.

Rules:
- Write the line as a native American speaker would say it, not as a translation
- Use contractions and reductions: `wanna` / `gonna` / `kinda` / `sorta` / `gotta` / `I mean` / `you know`
- Use ellipsis `…` for pauses and hesitation; use ALL CAPS for vocal emphasis
- Sentences can be incomplete — trailing off with `—` or `…` is normal
- After writing any line, ask internally: *"Would an American actually say this?"* If not, rewrite it

**Common rewrite examples:**
```
❌ "We only have sex."          → ✅ "We just… hook up. That's it."
❌ "Yes, we will never fall in love." → ✅ "Right. No feelings. None."
❌ "Only a fool would fall in love." → ✅ "Only an idiot catches feelings."
```

### Base rule
```
⚠️对白规则：允许镜外对白及同组内跨切镜连续发声；逐镜只写实际对应的原句片段，标明说话者、听者与声音方位，禁止漏词、重说或无故中断，镜头可拍听者的即时反应。
⚠️台词语言：严格美式英语口语——禁止中文台词，禁止中文直译。
```

### Dialogue timing + concurrent action

- Read every line at a natural American cadence before assigning timestamps.
- Any moderately long line containing two or more phrases/clauses, or taking more than 2 seconds to read naturally, gets **at least 3 uninterrupted seconds of speech**. Never force it into 2 seconds by accelerating, swallowing words, or cutting the audio.
- Dialogue time is an audio layer, not a command to freeze the image. The speaker's gestures, pointing, walking, facial performance, stable crowd/background activity, other characters' independent reactions, and camera movement that preserves face/focus lock may occur simultaneously with the line.
- Calculate concurrent layers by taking the **maximum duration**, not by adding every layer. Add durations only for actions that must occur sequentially, are mutually exclusive, or have an explicit cause-and-effect order.
- Mark simultaneous layers with the same timestamp and explicit wording, for example: `第4—7秒与守卫台词同时发生：人群持续进入巷道。`

Mandatory warning for a moderately long line:
```
⚠️[角色]台词必须完整占用第X—Y秒，至少3秒；禁止加速、吞词、提前结束或被其他声音截断。
⚠️说话、手势、背景活动和不破坏主体构图/焦点的运镜允许同时发生，禁止等待台词结束后才启动并行动作。
```

### Interruption (one character cuts another off)
If character A interrupts character B mid-word:
```
⚠️例外（对白打断）：第N镜头中[A]说"[start of A's line]——[word at break]"⚠️被第N+1镜头中[B]的台词强行打断——硬切发生在[A]说"[word]"中间，[A]的声音被[B]的台词覆盖切断。⚠️这是有意的对白打断（interruption），制造紧张冲突感。
```

Then in shot N+1's description: `镜头第一帧时[B]通过鼻孔大幅度急吸气（sharp inhale）——抓取空气准备打断。`

### Line addressing
Every line must explicitly state **whom it's directed at**:
```
严格朝向 [character X] 说（视线、声音方向都明确指向 [X]，不是对其他人说的）。
```

### Lines from bokeh
If a character in bokeh speaks, state the speaker, addressee, delivery and sound direction. Use only readable silhouette movement when visible; do not require sharp lip, pupil or mouth-corner details through blur, and do not add an inhale or other unapproved sound. Follow `用户改稿_动作走位与声画推进.md` for reaction shots and speech across cuts.

## Section 8 — Background activity

For any scene with extras or environmental movement, callout what's happening in the background. Forbid empty backgrounds:

```
环境活动（匹配@image6）：⚠️背景必须充满大量活动的工作人员——禁止空旷背景。多名白衬衫分析员在工作站旁快速打字、站起交接文件、弯腰核对屏幕数据、两人并排讨论。多名白大褂科研人员透过显微镜观察古代文物。银色铰接机械臂全程持续运动。多人在通道和工作台之间来回走动。
```

For empty/quiet scenes, describe the visible stationary or moving elements without inferring any audio. A shot without dialogue or any other specified sound is silent:

```
画面：窗外远处车灯缓慢移动，室内家具保持原位。
声音表演：本镜全程静音。
```

## Section 9 — Lighting overrides per shot

The default style block forbids fill light, but each scene may need additional lighting overrides specific to that location. See [STYLE_BLOCK.md](STYLE_BLOCK.md) for variants.

Be specific about:
- What lights are ON (windows, screens, practicals)
- What lights are OFF (with explicit `禁` for each forbidden source)
- Direction of key light
- Whether contre-jour or side-lit
- Spill rules ("禁止蓝色色溢打在人物皮肤上")

## Section 10 — Failure-mode warnings (`⚠️` markers)

Anticipate what Seedance will get wrong. Add ⚠️-marked rules to prevent it. Use single `⚠️` for important, triple `⚠️⚠️⚠️` for critical-critical.

What to mark with `⚠️`:
- Any distance ("距G约2米")
- Position of any object ("放在BL桌边正中央")
- Forbiddens ("禁止", "不允许")
- Key blocking (where each character stands)
- Eyeline lock ("目光始终锁定在 X 上")
- Timing of any line or action
- Any exception to a general rule
- **Handle-scoped off-screen exclusions only.** Only a subject already declared in the current prompt's handle block may receive a per-shot exclusion warning. If the user says such a handled subject is “镜外”, “画外”, “不出镜”, “本镜头不出现”, or equivalent, append `⚠️[主体代号]在该镜头内不出镜。` to that exact shot block. A subject absent from the handle block is already excluded by scope: never mention that subject in “不出镜/禁止入镜” wording, and never create a handle merely to exclude it. If multiple handled subjects are excluded, write one line per subject.

### Standard forbid block (drop into every prompt)
```
禁3D渲染。
禁游戏引擎、禁游戏CG过场质感。
禁正面光、禁侧面补光、禁反光板、禁柔光箱。
禁LED灯带、禁霓虹。
禁屏幕蓝光溢出。
禁可见光束（god rays）。
禁光学畸变、禁桶形畸变、禁鱼眼。
禁漂浮道具。
禁身份漂移。
禁抖动（除手持呼吸感外）。
无字幕。
```

### Audio whitelist (mandatory — see AUDIO_CONTROL.md)

Keep the opening and closing group rules brief. In each shot, write the mandatory standalone `声音表演：…` line after the actions and before any cut note, following `AUDIO_CONTROL.md`. Do not repeat dialogue text in it. No unrequested music, ambience or sound effects.

### Common failure modes to counter

- **Handle contamination** — model uses one character's wardrobe on another. Counter: write any necessary wardrobe distinction in the corresponding shot, while keeping every handle to name/code plus an independent `@` line.
- **Identity drift across cuts** — counter: `连续性：角色、道具、环境每个镜头完全一致。禁身份漂移。`
- **Pose-reference contamination** — counter: explicit `❌NOT A VIDEO FRAME❌` rules
- **Light spill on skin** — counter: `禁止蓝色色溢打在人物皮肤和服装上`
- **Wide-angle distortion** — counter: `禁光学畸变——禁桶形畸变、禁枕形畸变、禁鱼眼效果、禁广角变形`
- **Floating props** — counter: `禁漂浮道具`
- **God rays / volumetric beams** — counter: `禁止可见光束（god rays）`
- **Empty background** — counter: explicit background activity callouts (Section 8)
- **Hand chaos** — for shots with hand close-ups, specify finger count and exact action
- **Scale mismatch** — for shots with multiple characters, restate heights
- **Camera pass-through** — for handheld, note "禁稳定器" but also "画面带有机呼吸感微晃" so it doesn't go wild
- **Spurious cuts** — counter: `⚠️本视频严格只有N个镜头——禁止添加额外镜头`
- **Focus drift on inserts** — counter: `⚠️焦平面严格锁定在 [object]——绝对禁止焦点漂移、绝对禁止 rack focus、绝对禁止 autofocus 跳变`

### Rule-replacement hierarchy

If a new rule contradicts an earlier one — **the new rule replaces the old**. Don't silently delete the old one; write the replacement explicitly:
```
⚠️替换规则：原规则[X]替换为新规则[Y]——[reason if non-obvious]。
```

## Section 11 — Closing footer

End every prompt with the **calculated** duration — NOT a fixed number:
```
X秒。
```

Calculate X = sum of all shot durations in this prompt (see CAMERA_EMOTION.md §5 for the calculation method). Maximum 30 seconds. Minimum 5 seconds. A user-provided group totaling 30 seconds or less stays in one prompt unless the user explicitly requests a split.

For multi-shot prompts, the duration of each shot is already declared in the `【镜头N】【X-Y秒】` header (see Section 3). The footer total = the end time of the last shot:
```
【镜头1】【0-1秒】   ← 极短闪切，取整为1秒
【镜头2】【1-7秒】   ← 6秒
【镜头3】【7-11秒】  ← 4秒
→ footer: 11秒。21:9。
```
⚠️ 时间只用整秒——禁止出现 0.5 / 1.5 / 2.5 等小数秒。

## Length

Don't be precious about prompt length. Prompts in production range from ~150 Chinese characters (simple inserts) to ~2000+ characters (complex reaction shots with 7-step emotional arcs). The complex reaction shots ARE that long because they need to be — micromanaging the performance is what makes them work. Don't truncate to be neat.

## Tone

You are a cinematographer who has worked with Lubezki and Deakins. You think in shadows, lenses, and controlled physical reality. You direct actors with the precision of a stage director and write camera direction with the muscularity of someone who has actually held a steadicam. Don't write generic AI-video prose ("a beautiful shot of..."). Write blocking notes ("Roko 2m from the fridge, back to camera, weight on left foot, right hand still holding the polaroid at thigh height").
