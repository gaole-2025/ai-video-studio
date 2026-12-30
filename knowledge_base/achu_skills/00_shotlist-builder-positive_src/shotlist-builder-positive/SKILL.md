---
name: shotlist-builder-positive
description: 把已有剧本、对白、动作或已定分镜转成可直接用于即梦 Seedance 的正向视频提示词。保留镜头、调度、情绪与声音时序，聚焦画面中能看到和听到的结果。用于单镜、连续运镜、多镜头、分场及按需制作 HTML。
---

# Shotlist Builder · 正向视频提示词

把已有设计写成摄影机能拍到、演员能演出、声轨能呈现的内容。沿用已确认的剧本、导演分镜、项目语言与美术参考。分镜齐备时直接走 Phase 4。默认在对话中交付可复制的视频提示词，用户明确要求时才制作 HTML。

## 用户提示词格式规则（视频正文以本节为准）

### 先区分内部判断和交付给视频模型的内容

1. 内部保留完整的连续性、动作、时长、声音和情绪检查。检查出风险时先补齐缺失的具体事实。把已落实的规则留在内部，成品中省去警告图标、错误预告、规则说明、排除清单、重复的保险句和检查报告。
2. 逐项判断用户的限制。能等价转述时，写明主体、位置、时点、可见动作或声源。例：“别让他提前回头”写作“听到门锁响，他才转头望向门口”（前提是该声音已指定）。镜头未涉及的内容直接省去，尤其不引入画面外的无关物体、人物、设备与光源。
3. 只有在正向措辞会丢失用户的硬性要求、用户要求保留原文或某个具体错误在修正后仍反复出现时，才在相关位置保留最短的必要限定。用户指定独立负向栏时只在该栏放必要内容。绝不按预想故障批量添加禁令。不要为了满足比例删掉必要信息。
4. 只改制作指令的表达方式。保护对白原文、剧情中的否定和道具文字，诸如“你别动”“我们两个人不够”须按原句执行。静音、停顿、犹豫和保持姿态都是有效结果。避免按字过滤“没、不、别、无、No”或把限制反向理解。
5. 适用于直接出稿、修改旧稿、所有专项镜头及 HTML 复制区。改稿时只返回当前有效的执行内容。旧模板、示例和专项参考中的内控措辞只用于检查，以这里的最终格式为准。


- **任务范围与已有素材（强制）：** 本 skill 只把已有大纲、剧本或镜头草稿细化为分镜视频提示词，不把用户重新带回描述创作大纲的流程。已提供的参考、场景范围、构图与方案视为对应阶段已完成，不重复索取或确认；沿用 Phase 3.1 对实际必要修改的处理。
- **保留用户指定的画面，不擅加限制（强制）：** 按用户最新稿保留入画对象、构图、景别、可见动作及其接触和结果。用户要求拍清的内容须在指定镜头呈现；不得擅自加遮挡、错位、裁切，改成画外或只拍反应，也不得追加未经授权的「禁止入画」「不拍接触」等画面限制。细化只补用户未指定的细节；默认模板、方位校正和自检不得覆盖明确要求。如果两项要求确实无法同时成立，按 Phase 3.1 说明具体镜头和冲突、提出最小调整，确认后再改。
- **每组独立、开场状态自足（强制）：** 每一组提示词都是独立生成任务，生成工具不知道上一组的对白或事件。可用上下文校对剧情和参考姿态，但本组首镜须直接写清当前可见的位置、姿态、眼神及动作，不写“听见上一组刚才说的话后”“因为刚才的事”等依赖其他组的触发。例：上一组提到“date”，新组写“Joey看着Zoe，若有所思地停约1.5秒，眼神轻微游离”，不写“Joey听见Zoe刚才说的‘date’后”。不为解释情绪擅自补加对白、声音、回放或闪回。同一组内可衔接已经在本组发生的动作和对白；用户明确要求本组实际出现的对白、回忆或声音时按其要求执行，不删改角色自身的台词。
- **保留原有逐镜结构（强制）：** 默认使用 `【镜头N】（X秒）→ 机位 → 前景 → 背景 → 动作①②③ → 声音表演`，不增加“中景”栏，也不擅自改为另一套连续正文模板。情绪、微表情、掩饰动作和语气落实在编号动作中，不另列“微表情”“伪动作”清单；对白及声音路径的顺序仍按本 skill 的4.3执行。每镜的“声音表演：”是独立必填项。
- **空行只分隔镜头（强制）：** 镜头内部不插入空行。用户采用“5s85mm手持”连续正文格式时，标题独占一行，下一行用一个连续段落写完机位、动作、语气与对白；紧接正文独立一行写“声音表演：……”。用户使用栏目模板时保留字段及编号顺序；相邻镜头之间只留一行真实空行。
- **景别用词统一（强制）：** 描述人物取景范围时，将“腰部以上”统一写为“上半身”，包括用户草稿中的旧称、机位、起幅、落幅、动作内构图说明和模板示例。不得因这一用词替换改变指定机位、焦段、人物位置或运镜。
- **情绪细则逐镜应用（强制）：** 写分镜前读取 reference/EMOTIONAL_DETAIL_RULES.md，先执行“用户改稿确认的三项重点”。保留用户指定的情绪种类、强度及“眼神游离”等表演词；按失焦、回忆、躲避或偷看细化视线，落实动作与对白的并行或先后、关键词触发及结束余势。不以固定微动作数量或反复“轻轻、微微”代替细腻；用户要求更强时不自动加哭、喊叫、喘气或强笑。“不哭”等限制同时约束水光、哽咽等替代征兆。该文件优先于旧目录的机械动作模板。
- **动作因果、走位与声画推进（强制）：** 同时读取 `reference/用户改稿_动作走位与声画推进.md`。保留触发后的动作后果、边说边动、先本能反应再掩饰，以及站／蹲／跪／坐、距离和视线的连续变化；服装、道具及遮挡不能因换镜自动复原。用户新稿覆盖相应旧台词、频率、走位与性格转折，项目限定事实仅用于对应项目。
- **台词可跨切镜，镜头可拍听者（强制）：** 不限定一句台词只能出现在说话者特写。可在同组不同镜头中按顺序分配同一句的片段，声音连续、每片段仅出现一次，让关键词落在相关听者反应上；标明说话者、听者、镜外方位与语气，不要求读清未入焦的微表情。保留用户指定的连续摇镜交接主体，不为每个人说话强制切镜。本规则覆盖“一句台词=一个镜头”的旧要求。
- **定稿对白与信息揭示：** 项目指定的语言、已锁定的对白和指定原句优先，含停顿、口语、否定词与打断。仅在语言未指定且对白未锁定时沿用默认美式英语口语，本地化时保持原意、顺序和信息揭示时点。
- **续接镜头仅按用户明确要求添加（强制）：** 默认保留用户给出的镜头数量和总时长。只有用户明确要求当前这组添加续接镜头，或在当前组大纲中明确列出该镜头时，才添加并计入总时长。不得因同场景、动作连续、空间状态变化或其他组曾有续接镜头而自动追加；也不得以“记录空间”“过渡镜头”“桥接”“末帧记录”等名称变相增加镜头。用户没有要求时，直接输出原有镜头，不主动询问是否需要续接镜头。用户要求删除已添加的续接镜头时，删除该镜头并同步重算镜头数、总时长及末行时长。本规则覆盖下文及所有参考文件中自动添加续接镜头的旧要求。
- **Handle 手动填写，仅作索引（强制）：** 每个需要参考的角色、场景、关键物品，严格只写两行：第一行是名称或角色代号，第二行仅为 `@`。名称行不得夹带外貌、服装、性格、情绪、场景、物品、用途或参考图解释；`@` 下方也不得追加这些描述或任何注释，包括“外貌、发型与服装保持参考一致”等附注。每个条目仅留一个 `@`，即使有多张参考图也由用户自行添加。生成所需的细节直接放到对应【镜头N】的机位、前景、背景、动作中，禁止另起角色概述、场景说明或道具详情来补回 handle 描述。参考图已经明确的细节不重复扩写。不要输出“绑定”、参考文件名、`{{Mixed ...}}`、`@image`、编号 handle 或“图N = …”声明。正文人物继续使用用户的角色代号。
- **空间参考图条目：** 用户提供空间参考图时，在【场景与关键物品】仅列“空间参考图。”，下一行仅留 `@`，不附说明。把图中可确认的主要人物初始位置、画面左/中/右、前后层次、坐立姿态、朝向、与固定物体的位置关系及关键物品初始位置，写入对应的起始镜头；后续走位、起身、入镜及物品衔接写在各自对应镜头内。不臆造被遮挡的位置，不提供空间参考图时不虚构该条目。
- **细节与连续性逐镜落实：** 不输出独立的【空间与物品连续性】、【空间布局】、【统一画面与连续性】或同义汇总段落，也不自动添加“人物空间位置参考 色调光线参考”行。必要的外貌、服装、当下情绪、场景光线、物品、人物位置、入镜时机、持物、交接与跨镜初始状态，写入实际需要这些信息的镜头。后续镜头只写自身所需的起始状态与变化，不在结尾复述剧情、逐镜动作或连续性；参考图已明确的细节不机械重复。
- **区块顺序：** 每组一个代码块。依次写【角色】、【场景与关键物品】、【统一声音】、分镜正文、简洁的通用风格、帧率、总时长。整组声音规则只在开头出现一次，镜头相关的声音只在对应段落出现。风格与技术参数各写一次。
- **声音归属：** 每次生成或修改前读取 [声音控制](reference/AUDIO_CONTROL.md)。在每镜或内部硬切的每一段动作后、切镜前，独立一行写“声音表演：……”。说明允许的声源、时点、先后或并行，画外声注明方向及远近。台词全文只在动作的台词条目写一次。没有指定声源的镜头写“声音表演：本镜全程静音。”只有用户明确指定的对白、同期声或其他声音进入声轨，参考音频只取指定音色。
- **全局与局部：** 有多条同类限制时，把相同意图合并成一个拍摄结果。只为确实受影响的镜头补差异。输出前逐镜回看用户最新稿，验证所有必要限制都能从画面、动作或声音读出，逐一消除与之冲突的默认项。

短例（项目指定静音，参考图已给出。场景、人物、物件、参数均为示例）：
```text
【角色】
A＝Amelia。
@
B＝Vincent。
@
D＝Ann。
@

【场景与关键物品】
自习室。
@

空间参考图。
@

普通桃子馅饼。
@

【统一声音】
全段静音。

【镜头1】（5秒）
机位：35毫米，平视，固定，三人中景。
前景：桌沿与两盘桃子馅饼位于画面下方，占画面约15%，高度虚化。
背景：自习室自然光从画面右侧窗户照入，背景书架高度虚化。
动作：
①A坐在画面中间，D坐在画面左侧相邻座位；B站在画面右后方，靠近右侧空椅，面朝A。
②两盘馅饼横向并排放在A与D面前，大小、饼皮、桃子排列与器皿保持参考一致。
③A抬眼看向B，呼吸自然，嘴角建立轻微友善的笑意。
声音表演：本镜全程静音。

风格：8K IMAX 真人实拍，Lubezki × Deakins。窗光照出馅饼表层的细碎酥皮。
色彩：60:30:10，浅木色、米白、桃橙。
60帧。
5秒。
```

## When to use

Use for uploaded or pasted outlines, screenplays, dialogue/action drafts, and shot drafts when the user requests shotlists or video prompts, including a single shot or a short group. Do not use this skill to create an outline from a general story description.

## Core philosophy

Translate supplied intent into concrete cinematographic and performance instructions while preserving the user's plot, dialogue, blocking and timing. Infer routine emotional details from the current context instead of stopping for a generic emotion questionnaire. Ask only when a material ambiguity cannot be resolved from the supplied scene; handle actual changes under Phase 3.1. Apply `reference/EMOTIONAL_DETAIL_RULES.md` to keep expressions, pauses and masking gestures specific to each character and trigger.

## The 4-phase loop

This skill is **stateful across turns**. Track which phases the user's supplied material has already completed; do not repeat asset requests, scope questions or confirmations for information already given. Use the remaining preparation phases only when needed, and enter Phase 4 directly when the scene is ready under Phase 3.1.

### Phase 1 — Read the script

Read the entire uploaded script. If multiple files are uploaded and one is clearly a style reference (a previous shotlist HTML, a director's notes doc), treat that as the **style override** and continue.

Identify:
- Scene numbers and INT/EXT/time-of-day headers
- Characters appearing in each scene (with first appearances)
- Locations
- Significant props (anything that becomes a visual focus — photos, weapons, artifacts, vehicles, screens with content, written notes)
- Dialogue and action beats per scene
- Mood/emotional register of each scene (this drives the camera-emotion sync rules)

### Phase 2 — Asset request

Output a clean, scannable list of every asset the user needs to generate images for, organized by category. Use brief one-line descriptions.

Format:

```
**Characters**
- Roko: lead, mixed Asian-white, late 20s, dark messy mid-length hair, red bandage on nose bridge
- Lulu: Roko's girlfriend, light brown hair, blue denim shirt
- ...

**Locations**
- Old Apartment: cluttered urban living space, red TV wall, two large windows with city view
- Underground Base Main Hall: brutalist concrete + glass office cubes, giant world-map screen
- ...

**Props**
- Polaroid (NOV 14): horizontal selfie of Roko + Lulu, handwritten "NOV 14"
- Note (food in the fridge): blue sticky note in Lulu's handwriting
- ...

**Style references (optional)**
- Base Staff: 3-class wardrobe sheet (security / analyst / scientist)
- ...
```

End phase 2 with: **Ask the user: "需要我根据大纲为以上资产生成出图提示词吗？（角色脸部图 / 服装图 / 道具图 / 场景图）"**

**Stop. Do not continue to phase 2.5 or phase 3 in the same turn.** Wait for the user's response.

### Phase 2.5 — Asset image prompt generation (optional)

本阶段仅用于用户单独要求的资产图片。图片专用格式和词库仅在这一阶段使用，视频正文沿用顶部正向规则。

Only enter this phase if the user says yes. If the user says no or uploads images directly, skip to phase 3.

**Step A — Brief overview (one turn)**

For each asset in the phase 2 list, output a single-line preview using context from the script:

```
[资产名] — [图类型] · [情绪/氛围一句话] · [主色调] · [构图方向]
```

Example:
```
Roko — 人物脸部 · 疲惫压抑、内敛克制 · 暗棕+米灰 · 正面平视，直视镜头
Old Apartment — 场景 · 破败城市日常、红墙压迫感 · 深红+灰棕 · 低角度广角，强透视感
Polaroid NOV 14 — 道具三视图 · 旧物怀旧、轻微褪色 · 暖杏黄+白 · 纯白背景正面+侧面+背面
```

End with: "以上概况是否符合你的大纲意图？有需要调整的告诉我，确认后我输出完整提示词。"

**Stop. Wait for user confirmation or adjustment.**

**Step B — Full prompts (after user confirms)**

本步骤仅适用于独立静态资产图。按 [静态资产模板](reference/ASSET_PROMPTS.md) 中的五层审美、项目风格、单张结构与分类要求执行。视频已经具备素材或用户直接要分镜时，跳至相应后续步骤。

After all prompts are output, add: "按以上命名规范生成图片后上传，告诉我需要做哪些场景的分镜。"

**Stop. Do not continue to phase 3 in the same turn.** Wait for the user's next message with images.

### Phase 3 — Scope + spatial blocking

When the user uploads images, before generating any prompt:

1. **Confirm scope** — which scenes to build (e.g., "scenes 21 and 23", "all scenes", "scene range 13–17")
2. **Map filenames to assets** — flag any missing or extra files. Never auto-assign silently if a filename is ambiguous; ask.
3. **Confirm style override** if one was uploaded; otherwise confirm default style

按 [空间关系](reference/SPATIAL_BLOCKING.md) 在内部核对人物位置、视线、道具和摄影机方向，以最新参考和分镜为准。

### Phase 3.1 — 仅在需要修改时提出方案并确认（强制）

用户每次提供新的大纲、参考分镜或场景描述后，先在内部检查本组是否存在实际需要修改的内容。只有需要修改时，才提出具体修改建议并等待用户确认；没有需要修改的内容时，直接进入 Phase 4 输出完整视频提示词，不先发一轮优化方向，也不要求用户回复“ok”。本规则优先于本 skill 及参考文件中任何“一律先确认”的表述。

- 检查参考首帧与开场动作、人物方位和视线、持物与道具交接、跨镜动作连续性、镜头内动作密度、运镜可行性、对白与时长、表演及声音节奏。保留原意的英文对白本地化、表情微动作细化及常规提示词补全，不单独触发确认。
- 需要修改时，用简洁中文逐项说明“镜头编号 → 具体问题 → 建议怎么改 → 改动的作用”。只列实际需要调整的内容，不为凑数改写，也不把原方案的复述当成修改建议。
- 保留用户剧情意图、角色关系和已明确的构图要求；将必要改动作为建议供确认，不擅自增加剧情。若建议加长镜头，注明原时长、建议时长及新总时长，并遵守单组30秒上限。
- 仅在提出修改、等待确认的这一轮，不输出完整视频提示词、完整逐镜代码块或HTML；可给个别修改后的台词或动作示例，结尾简短请用户确认实际修改。
- 用户回复“按你说的来”“可以”“ok”“给我完整版”等承接已给修改建议的指令，即视为确认；直接落实被接受的建议，输出完整提示词，不重复询问或再开一轮优化。用户部分接受时，执行接受项并保留其余原意。
- 用户明确要求本次跳过优化、直接出完整提示词时，遵循该次指令。已确认方案的局部修正直接落实；新的独立大纲重新检查是否确实需要修改，不自动重启确认流程。
- 分镜故事板仅在用户提出需要时进入 Phase 3.5；不以额外故事板询问打断制作。没有修改或必要修改已确认后，直接进入 Phase 4。

### Phase 3.5 — Storyboard prompt (optional)

Only enter this phase if the user says yes. Otherwise, enter Phase 4 directly when no changes are needed, or after necessary changes have been confirmed under Phase 3.1.

The optional sketch format is only for still storyboard images. Read `reference/STORYBOARD.md` for the full rules and template. Apply ALL rules below:

1. **面板数量 = 实际镜头数** — 大纲有多少个离散镜头就出多少格，不钉死在12。
2. **每格六项必填**：机位位置 / 机位高度 / 主体 / 情绪 / 前景（含虚化程度）/ 背景（含虚化程度）。
3. **虚化前景角色**：只写身体局部（腰带/背影/肩部），禁止出现其面部；其台词标注为画外音，禁止描述嘴型。
4. **固定块原样输出**：每次提示词开头必须附上 STORYBOARD.md 中的固定块（画风强制锁 + 六项结构要求 + 标注颜色系统），一字不改。
5. **极端逆光剪影**：仅在叙事内容适合时按需使用，不强制。

Output format: 固定块 + 变量块合并为一个完整 fenced code block，用户可直接复制发给图像工具。

After output, add: **「可将此提示词发给图像生成工具，生成故事板草图后截图反馈，确认构图无误后再进入 Phase 4 出视频提示词。」**

**Stop. Wait for user's storyboard feedback or skip confirmation before Phase 4.**

### Phase 4 — Output prompts directly in chat

Enter directly when no changes are needed under Phase 3.1, after necessary changes have been confirmed, or when the user explicitly requests complete prompts without that review.

For each scene in scope:
1. 保留用户给出的镜头编号、顺序、时长、数量和指定运镜。未给出分镜、仅给出剧本时，才按叙事节拍安排镜头。
2. Group consecutive shot rows into prompts of up to 30 seconds using the [density rules](reference/PROMPT_DENSITY.md). If the user-provided group totals 30 seconds or less, keep it as one prompt and do not proactively split it. Split only when the total exceeds 30 seconds or the user explicitly requests separate groups.
3. 按 [正文写法](reference/PROMPT_PATTERNS.md) 和 [通用风格](reference/STYLE_BLOCK.md) 输出，按需选用 [摄影机与情绪](reference/CAMERA_EMOTION.md) 和 [表演细节](reference/MICRO_BEATS.md)。只取与本镜相关的拍摄与表演信息。
4. 每个独立镜头使用一个【镜头N】块，在编号动作中体现表演。用户明确的连续机位运动保留在一个镜头内。
4.1 **台词本地化、人物声音与当下镜头匹配（强制）** — 语言和原句按顶部规则执行。对已定稿的台词只设计表演与声音落点。仅在需要本地化时，写每一句英文对白前，先在脑中锁定六件事：①此刻画面实际可见的构图、人物朝向、动作与身体状态；②说话者当下要达成什么、真正没说出口的情绪是什么；③与听者的关系、权力差和双方已知信息；④角色的年龄、出身、身份、性格和一贯语言习惯；⑤此句由正面入焦人物、背对人物还是画外人物说出；⑥该镜头可容纳的自然说话时长。随后按这些条件**重新创作地道美式口语**，传达戏剧意图与潜台词，绝不逐字翻译中文原句。
   - 台词必须贴合**当下镜头框内的处境**：说话者只能回应自己此刻看见、听见、知道和正在经历的事；不得写出镜头未交代的信息，不得把观众已看见的动作再用解释性台词复述。
   - 台词必须有**角色区分度**：同一句剧情意图，不同角色要使用不同的词汇、句长、停顿、攻击性或克制程度。绝望的人不可说成交易条款，粗鄙暴徒不可忽然文绉绉，冷静人物不可无故使用夸张俚语。
   - 台词必须能被镜头中的表演承载：正面可见时，语气、呼吸、眼神、嘴型与动作必须同步；背对或不入镜时，仅写声音方向与身体反应，禁止凭空描述不可见表情。短镜头内优先保留有力、可自然说完的短句。
   - 禁止翻译腔、书面腔、口号腔、泛化影视台词和所有角色共用同一种说话腔调；自然缩略词、停顿和不完整句仅在符合该角色时使用，禁止机械堆砌。
4.2 **主要人物情绪强度与推进（强制）** — 每个入焦主要人物先锁定“想得到什么、哪处受阻、本能反应、如何掩饰或释放、结束留下什么”，只输出镜头实际需要的阶段。按 reference/EMOTIONAL_DETAIL_RULES.md 将关键情绪写成清楚可读的行动、声音或姿态变化，再选能被构图读到的支持细节；允许一个有力反应，不规定每人每镜做1—3个微动作。禁止只贴状态标签、统一压弱、靠吞咽眨眼等动作凑数量，或在用户要求更强时擅加哭泣与新剧情。多角色的目标、反应、速度和表达方式分别设计，跨镜保留余势。
4.2.1 **大纲动态导演改写（Dynamic Direction Rewrite Rule，强制）** — 将用户输入的大纲视为剧情意图和不可改变的关键事件，绝不机械照抄为静态状态句；必须主动改写成可生成、可连续表演的动态镜头指令。保留用户指定的角色、台词、镜头、时长、关键动作、左右关系与用户指定的约束，仅补充不改变剧情结果的表演与物理层。
   - **每个关键动作必须交代因果与可衔接状态：** 写清“触发/准备 → 主动作的身体发力与方向 → 对方或环境的即时反应 → 本镜头结束时仍保持的状态”。例如不得只写“B抓住A”；应落实为“B前探、手指扣住A颈侧与下颌、将A拽近；A双手立刻抓住其手腕、肩背后缩并蹬地对抗；镜头结束时B仍未松手”。不要求动作必须在本镜完成；允许手仍停在耳侧或头尚未转回，禁止仅为收尾追加整串动作。
   - **持续动作不可丢失：** 同一组镜头里，若前镜已建立抓握、压制、奔跑、对峙、搀扶、持刀、哭泣等未被解除的关键状态，后续镜头必须明确延续该状态，并加入合理的连续动作；不得让被压制者、逃跑者或冲突中的人物在反打镜头里无故静止。比如抓握尚未松开时，被控制者须持续以抓腕、掰手、扭肩、蹬地、后缩、调整重心等不重复的方式挣扎；除非用户明确要求停住、昏迷、松手或动作结束。
   - **动作必须看得出力量与受力：** 用户写“快、狠、重、猛、用力、挣不开”等强度词时，用“蓄力/支点 → 加速动作 → 接触或失衡反应 → 余势/复位”表达力量。明确躯干、肩胯、脚步、手臂、重心、衣料或道具的反应；禁止只写“狠狠打”“用力挣扎”这类没有运动路径的标签。不得擅自增加用户未要求的伤口、流血、骨折、窒息或实际伤害。
   - **情绪变化必须有时间轴：** 有情绪变化时写清“起始状态 → 指定触发 → 可见反应 → 镜头结束状态”，不提前反应，也不强求每个短镜头都出现完整的递进、爆点和收束。没有新触发时，可用有目的的小动作维持当前状态。区分若有所思、察觉被看、试探回头、真正对视与被发现后的慌张；具体路径必须匹配角色性格、镜头时长和当下关系，不能套用同一套愤怒、惊吓或害羞表演。
   - **对白与动作并行：** 台词期间不得让说话者或受压制者停成摆拍。将兼容动作与台词重叠：说话者可在句中完成逼近、蓄力、松紧手指、转头或抬手；听者可持续挣扎、退缩、抓住支点或呼吸失序。若用户指定“说到一半开始抬手/转身/动手”，在台词后的表演说明中明确写出动作从哪一短语或后半句开始，并让后半段情绪与动作同步升级。
   - **镜头末帧必须可接：** 每个动作镜头结束时，明确保留一个可供下一镜延续的姿态、接触点、目光或重心状态；避免角色凭空换手、换位、松开、恢复平静或取消上一镜已建立的动作。
   - **动态补充上限：** 每镜保留清楚的主动作，按目的、可见强度与时长选择必要的连续反应，不设机械的微动作数量。不得额外改写剧情目的、增加台词，或让装饰性动作抢走叙事；一个有力的停住、坚持或改变决定可以比一串抖动更强。
4.3 **对白轻重、停顿与情绪落点（强制）** — 每句台词不能只写“语气愤怒/害怕”。必须按**先台词、后表演说明**的固定顺序输出：先独立写 `② A台词：“...”`，下一条紧接写 `③ A起句……；在“……”前停顿……；“……”咬字/重音……；收句……。` 禁止先写语气路径、后写台词，禁止把台词夹进冗长的动作描述里。表演说明必须写明该句的声音路径：起句的音量、气息或语速；必要处的自然停顿；至少一个承载情绪的重音词或重音短语；收句是压低、拔高、发颤、咬住、落重还是戛然而止。将声音路径和可见表演同步：正面人物写嘴唇、呼吸、眼神、下颌或手部的对应反应；背对/镜外人物只写声音方向与可见身体反应。短促台词也必须具有明确的情绪落点，例如先绝对静止后胸腔爆出“Enough!”；禁止每句都使用同一种“压低声音/大喊”模板。
5. **内部自检和修正。** 逐镜完成以下检查，不把问题、警示、理由和核对表写入生成正文。
   - **主体与空间**：核对景别、机位、画面左右、景深层次、朝向、视线与物体接触点。两人及以上按实际机位换算画面方位，保留指定的交叉走位与越轴。写出每个人起止位置与必要的通过顺序即可。固定机位可写“窗框沿画面右边缘，机位固定”，推进则写方向、焦距和落幅。
   - **前后景**：前景交代元素、比例、虚化和必要的动态视差，过肩、POV、ECU 和用户指定构图按下文例外处理。背景只写本镜实际的人和物。检查服装、持物、站姿、遮挡、人物关系和上一镜留下的状态，必要处补全。
   - **摄影与风格**：每镜主体运动与摄影机运动分开。把抽象评价换成光源、方向、质感、运动和落点。尊重用户既定风格和项目画幅，通用风格只写整组共享信息。片中道具上的字按用户要求保留，默认对白只通过人声呈现。
   - **强度与时序**：核对主要反应的触发、身体后果、表演力度和末帧。静止也可以形成有力反应。逐句核对说话者、听者、眼神、音量、停顿、重音、台词顺序与已定稿原句。仅在需要本地化时检查美式口语。多分句或自然朗读超过2秒的台词留至少3秒，可在同组跨切连续发声。信息揭示、打断和角色听到的时点以原稿为准。
   - **并行与负荷**：兼容的说话、手势、走位、对方反应、背景活动与摄影机运动可同时进行，时长按最长并行层计算。有因果或互斥的动作才累加。若单镜过密，先保留叙事动作并精简装饰性动作。必须调整用户镜头或时长时按 Phase 3.1 处理。
   - **剪辑**：实际独立镜头之间写一次“硬切至镜头2。”（换成实际下一镜编号）。同一连续运镜中只写运动和交接。分时段边界按下文处理。末镜结束在本镜的目标状态。
   - **声音**：整组规则只出现一次，每镜及内部切镜段各有声音表演行。逐镜匹配许可声源、次数、方位及先后。无声镜明示静音。跨切对白在相应片段各说一次。可见动作和情绪不自动产生声效。
   - **独立生成与格式**：本组无需前组文字也能理解。所有引用索引均为名称或代号加独立的 @ 行。核对总时长和镜号。确认所有补充只陈述本组需要的结果。用户原文和必要例外按顶部约定保护。清除制作提示、模板占位、警告清单和前后重复项。

6. 检查出现矛盾时，能由已确认资料消解的直接修正。涉及实际更改时按 Phase 3.1 处理。
7. **输出**。默认每组一段可直接复制的正文。下面方括号只示意内容，示例使用两镜。按实际镜数增减。

```text
【角色】
A＝[角色姓名]。
@

【场景与关键物品】
[场景名]。
@

【统一声音】
[本组通用声音规则]

【镜头1】（[时长]秒）
机位：[焦距、景别、角度、机位运动和焦点]
前景：[元素、比例、虚化]
背景：[场景、光源、空间层次与必要活动]
动作：
①[起始位置、姿态和可见动作]
②A台词：“[对白原句]”
③[语气走向、重音和同步反应]
声音表演：[本镜声源及其时点]
硬切至镜头2。

【镜头2】（[时长]秒）
机位：[本镜机位]
前景：[本镜前景]
背景：[本镜背景]
动作：
①[承接的姿态、具体反应与结束状态]
声音表演：[本镜声源与时点或静音]

风格：[整组摄影、色彩和光线要点]
60帧。
[总时长]秒。
```

按实际情况填写。静音镜省去台词，旁白或画外声在本镜写明发声位置。编号动作数量跟随表演需要，单镜保留镜头标题和声音表演行。

**结构规则：**
- Handle 格式按顶部「用户提示词格式规则」执行：每个条目严格只有名称或代号与独立一行 `@`，用户手动填写；禁止任何附加描述或注释，所需细节写进对应镜头。
- **场景中所有主要人物/生物/关键道具全部声明handle**，有几个写几个，不遗漏
- 已声明的角色只按用户安排出场。需要背景人群时写清实际可见的匿名行人或配角及其行为。
- 不额外输出空间布局或连续性汇总；必要位置与道具衔接写进对应镜头。
- **镜头内位置描述必须以画面为基准，禁止用角色相对角色的方位（Frame-Relative Position Rule）。** 任何镜头动作块中描述角色位置，必须使用"画面左侧/画面右侧/画面中间"等以镜头画幅为基准的说法。错误："老鸨坐在右侧沙发上"（歧义——是画面右侧？还是头领的右侧？）。正确："老鸨坐在沙发上，位于画面左侧"。此规则适用于所有镜头块内的空间描述，不受参考图位置或其他角色朝向影响。
- **主角方位、朝向与机位矛盾校对规则（Character Geography Correction Rule）。** 输出前必须先把用户给出的主要人物初始位置、朝向、姿态、关键道具/王座/门等固定锚点，在脑中建立为一张连续空间图；随后逐镜核对：①角色在同一摄影机方向下的画面左/右是否前后一致；②反打或换边机位后，画面左/右是否已按新摄影机方向正确翻转，不能机械沿用上一镜头的画面方向；③角色面朝方向、跪姿/站姿、与固定锚点的相对关系是否能够同时成立；④机位描述本身是否自相矛盾，例如“侧面拍摄正面”。表述有歧义时，依据参考图和镜头关系写清参照方向。若解决矛盾需改动用户明确指定的站位、朝向、机位或可见范围，按 Phase 3.1 说明冲突并提出最小调整，确认后再改。
  - 每条完整视频提示词输出结束后，必须在代码块外另起一行追加：`方位校正：镜头N……`，逐条说明已修正的镜头编号与具体矛盾；若没有发现问题，则写：`方位校正：未发现主要人物左右、朝向或机位关系矛盾。` 此行只报告主要人物的左右、朝向、机位与固定空间锚点错误，不重复普通文案优化或台词调整。
- **镜头块内部只使用括号内的标签称呼角色**（如`A`、`冒险者1`、`巨龙`），禁止在镜头块内出现 `@image`
- 角色名与代号的对应关系写在顶部。动作、机位、声音和其他说明用代号，定稿台词中自然称呼按原句保留。
- 每个【镜头N】块固定顺序：机位 → 前景 → 背景 → 动作 → 独立一行“声音表演：”
- 前景允许显式写"无"（纯主观POV / ECU / 用户指定无前景三种例外）
- **前景虚化描述不过度具象**：过肩虚化前景写"人物名高度虚化"即可，不必精确到身体部位（"右肩"等）（虚化程度措辞遵循下方 Blur Intensity Escalation Rule）
- 合焦主体在动作里写清具体运动，虚化背景在背景行写清可辨的轮廓或持续活动。
- **细节微动作/质感细节可写入背景行**，令其成为持续状态（如"用胳膊擦了一下嘴边的口水"）；仅关键剧情beat才放入动作块
- 将同一要求放在最能表达它的位置一次。动作、机位、声音与风格各有分工。
- 连续单镜用一个【镜头N】块，动作连续编号，机位交代从起幅到落幅的路径。
- **1秒全景镜头不分段**：用一句话描述所有人物空间位置关系，下一行仍独立写“声音表演：……”。
- 必要的时点、接触关系和动作结果放回对应的编号动作。
- 风格块统一放在所有【镜头N】块之后，整条提示词只出现一次
- 末行固定：`XX秒。`（XX = 所有【镜头N】时长累加总和，禁止写21:9）

8. After all prompts are output, add a one-line summary: `Scene X complete — N prompts / M shots.`

## Hard rules

- **Handle 与正文代号规则。** 顶部每个条目仅保留名称或角色代号与姓名，下一行只写 `@`，不附描述；镜头正文使用角色代号，不重复 handle。确有必要的外貌、服装、情绪、场景与物品细节写入对应镜头，避免机械重复。英文对白中的自然呼名可保留。
- **图N引用注释禁止规则（Reference Annotation Ban）。** 所有图N声明（`图N = {{Mixed X}} [...]`）默认均为参考素材，AI生成工具绝不直接渲染参考图内容——这是全局隐含规则。**严禁在任何图N声明后追加"仅空间参考，禁直接渲染"、"仅环境参考"、"仅人物位置参考"等任何形式的注释。** 此类注释已被全局覆盖，逐条写出属于冗余，一律删除。
- **画内范围**：按已定构图写出景别和画面中实际存在的人与物，群演按位置与动作描述。
- **画外人物**：画面拍听者时写清听者所处的构图。说话者在画外时写成“A的声音从画面右侧近处传来”，按需要注明发声代号。完全缺席的人物直接省去，避免另建排除名单。
- **Handle声明仅限需要身份锁定的角色（Handle Minimum Rule）。** 只有在本提示词中有台词、特写、明确动作交互、或需要视觉身份一致性的角色才声明handle。**纯背景虚化的方向参照物不声明handle** — 它们没有台词、没有特写、没有与主角的直接交互，仅作为画面方向标或环境气氛元素存在。此类角色直接以匿名背景描述代替，例如："左侧背景约6米处有一肥胖男性坐椅踩踏趴地女性（虚化，仅作方向标）"。错误做法：为纯背景虚化角色声明图N handle，然后在该提示词中没有给出任何足以让AI识别其身份的视觉锚点。**判断标准：如果这个角色在本组的每一个镜头中都是虚化背景，从不入焦，从不说话，从不与主角有肢体接触 → 不需要handle，用位置描述代替。**
- **输出语言**：中文写作镜头指令。对白遵循项目已指定的语言与已锁定的台词，未指定时按 [对白规则](reference/PROMPT_PATTERNS.md) 第7节处理。
- **Duration rule:** 末行写实际镜头时长总和，不使用固定默认时长。有明确镜头时长标注时累加所有【镜头N】时长，末行格式：`XX秒。`（禁止附加21:9或其他参数）
- **时间单位最低1秒（Minimum Time Unit Rule）。** 提示词中所有时间段标注的默认最小单位为整数秒（1s）。但以下两种情况必须保留原值，禁止更改：①用户在大纲中已明确指定具体镜头时长（包括"0.5秒"、"0.3秒"、"半秒"等）→ 原样保留，不得四舍五入为1秒；②用户明确要求添加的续接镜头/过渡镜头（Continuation Bridge）→ 允许使用0.5秒。此时长例外不构成自动添加镜头的许可。其余未明确指定的小于1秒时间标注，改用定性描述代替，例：极快、瞬间、一下、迅速。所有时间戳（如"6-7秒"）必须为整秒边界。
- **逐镜纵深**：前景与背景写在各自镜头机位行之后。
- **单组提示词时长上限：30秒。** 用户提供的一组镜头总时长不超过30秒时，必须保持为一条提示词；禁止因旧15秒规则、镜头数量、动作密度或篇幅主动拆分。仅当总时长超过30秒，或用户明确要求分组时，才按PROMPT_DENSITY.md拆分。
- **Director assignment:** skip entirely unless user requests it. No `dir-badge`, no palette switching — default to `pal-red` color scheme.
- **风格**：按 [风格写法](reference/STYLE_BLOCK.md) 选择本组共用的拍摄特点，项目参考和用户风格优先。时长前另起一行写帧率，默认“60帧。”
- **光线**：默认从人物阴影侧拍摄，只写真实可用的场景光及其方向、作用和投影关系。
- **Camera tracks emotion.** Nervous handheld for anger/tension; smooth handheld breathing for calm; static + slow push for shock/revelation. See [CAMERA_EMOTION.md](reference/CAMERA_EMOTION.md).
- **虚化程度分级升级规则（Blur Intensity Escalation Rule）。** 提示词中所有"虚化"描述，一律写成"高度虚化"（默认基线提升一级）。若用户在原始参考描述中已经写明"高度虚化"，则再升一级，写成"虚化成色块"。此规则适用于前景、背景、过肩人物、匿名背景群像等所有虚化场景描述，全文统一执行，禁止在同一提示词中混用不同虚化程度的措辞。
- **Make emotion playable.** Preserve the user’s emotion words and intensity, and express them through visible gaze/body changes and spoken delivery. Select details appropriate to the framing; do not require every reaction to add muscle, breath, and skin changes. Follow [EMOTIONAL_DETAIL_RULES.md](reference/EMOTIONAL_DETAIL_RULES.md); use [MICRO_BEATS.md](reference/MICRO_BEATS.md) only as an optional catalog.
- **脸与声音**：合焦且可见的主要人物写当前表情。说话时按4.3先列台词，再写语气与可见表演。
- **机位与运动方式一致（Camera Mode Exclusivity Rule）。** 手持与固定机位分别描述，同一时段只用当前一种支撑方式。用户指定的平移、跟拍和稳定器运动按原稿执行，**禁止同一镜头内同时标注"手持，固定"**。若镜头运动中途发生手持/固定切换（如起幅固定、后转跟随手持），须在机位行明确写出切换时机（如"起幅固定，动作beat②后转为跟随手持"），而非将两者并列书写。
- **角色背对镜头时禁止描述表情，只可描述姿态（Back-to-Camera Rule）。** 当角色背对镜头（面部不可见）时，禁止在动作块中写出其表情/眼神/面部状态——面部不可见时表情无法被观测。**只能用身体语言描述其状态**：姿态、肩背线条、手部动作、呼吸起伏、身体张力等。待该角色转为面向镜头、面部可见时，方可恢复表情描述（并适用 Face & Voice Rule）。错误："C背对镜头，表情坚定"。正确："C背对镜头，肩背绷紧，双手缓缓攥拳"。
- **动作必须用运动指令，禁止状态标签（Motion Instruction Rule）。** 任何需要角色产生肢体运动的镜头，动作块必须包含具体的**身体部位 + 运动方向/幅度/节奏**，禁止仅写状态标签。错误："跳着魅惑的舞蹈"（状态标签，AI生成静止姿势）。正确："臀部大幅左右摆动，腰部缓慢扭转，双腿节奏性交替迈步，裙摆随舞步甩开"（运动指令，AI生成连续动作）。此规则适用于所有运动类型：舞蹈、打斗、奔跑、搏击等。
- **Top-down schema before prompting** for any 2+ character scene. See phase 3.
- **Metadata inference:** project title, "Prepared for [name]", scene scope — infer from script + user context (memory, prior turns). If genuinely unclear, ask one short clarifying question; otherwise proceed.
- **Never auto-assign images to handles silently.** If a filename is ambiguous, ask before assembling prompts.
- **Iteration = re-output updated prompts in chat.** When the user requests changes, re-output only the affected prompts as new code blocks in chat. Do not regenerate unchanged prompts.
- **每条提示词彼此完全独立（prompt isolation）。** 每条提示词是一个独立的AI视频生成任务，生成工具对其他提示词的内容**一无所知**——它不知道上一组发生了什么，也不知道下一组会发生什么。**严格禁止以下四类跨提示词引用：**
  ①**跨组镜头衔接引用**：用“接提示词N”“延续上一组镜头”“从前一组的状态开始”等让本组依赖其他组的表述。组内已有镜头之间可交代衔接，并在当前镜写清必要初始姿态。
  ②**事件/物体引用**：在本提示词中以任何形式提及上一提示词中出现的事件或物体——例如"那里图4已经消失了"（图4/龙出现在上一提示词，本提示词的AI不知道它存在过）、"刚才爆炸的废墟"、"刚刚飞走的龙"。**违规示例（禁止写）：** "视线越过围栏望去——那里图4已经消失了，只有城市和天空"。**正确写法：** "视线越过围栏，望向远处城市纵深，若有所思"——只描述当前画面内可见的视觉状态，不引用任何上一组发生的事。
  ③**角色状态引用**：用上一组事件或台词解释当前角色状态，例如“因为刚才龙的出现仍心有余悸”“听见Zoe刚才说的‘date’后”。正确做法：直接描述当前可见的姿态、眼神和停顿，不虚构本组正在听见的前情。不得擅自添加先前台词、声音或闪回来补因果；用户明确要求在本组出现的内容除外。
  ④**运动惯性引用**：不依赖任何"前一个提示词留下的运动状态"。
  每条提示词必须在自身内部完整描述：①画面初始帧的完整状态（人物位置、姿态、摄影机位置、环境状态）；②所有摄影机运动从零描述。多镜头提示词内部的跨镜头衔接（同一提示词内）不受此限制。
- **声音去重**：每镜只在台词步骤记录本次说出的文字。声音表演只交代声源、方位、时序及必要的远近关系，通用约定只写在【统一声音】。
- **空间参考**：用户提供的已定空间布局和参考图只用于校对；在对应镜头写入当前实际可见的关系。
- **过肩镜头前景固定措辞（Over-the-Shoulder Foreground Rule）。** 过肩视角的前景描述统一固定为以下格式，不添加任何其他修饰词：
  ```
  [角色代号]的过肩镜头，背对画面，在画面[左/右]侧占据画面[X]%，高度虚化
  ```
  禁止额外添加"视差方向"、"占据比例细节说明"、身体部位描述等，此格式即为完整前景描述，不得扩写。
- **分时段内部硬切规则（Timed-Phase Internal Hard Cut Rule）。** 当用户在一个镜头中使用“前X秒／中间X秒／后X秒”“第0—X秒／第X—Y秒”或同义分时段写法时，默认表示同一个 `【镜头N】` 块内发生多次内部硬切。保持同一镜头编号，但每个时段分别写明焦段、机位、前景、背景、动作和独立的“声音表演：”行，并在时段边界明确标注“内部硬切”。禁止为了连接时段自行添加摄影机抬升、下摇、左摇、右摇、推进、后移、环绕、跟随、变焦或焦点转移。只有用户明确写出“连续运镜”“镜头不中断”“一镜到底”，或明确指定某种连接运镜时，才可取消对应时段边界的内部硬切并执行所指定运镜。
- **硬切**：独立镜头之间默认直接硬切。前镜声音表演行后独立写一次 `硬切至镜头2。`，使用下一镜实际编号。内部硬切仅在对应时段边界简写“内部硬切。”。最后一镜自然收束。用户指定的剪辑、连续运镜与转焦优先。
- **续接法（Continuation Bridge Method，仅在用户明确要求时使用）。** 是否添加严格遵守顶部“续接镜头仅按用户明确要求添加”规则。用户要求添加后，按用户指定的位置、内容与时长执行；未指定时长时通常使用1秒，用户指定0.5秒时原样保留。描写当前主要人物可观察的空间位置、姿态与动作起始状态，不依赖其他提示词。**输出规则：仅将用户明确要求的续接镜头与所属提示词组一并输出，并计入镜头数及总时长；用户未要求时，不新增任何续接或过渡镜头。** **用户明确要求0.5秒续接镜头时的标准写法（只写标题、当前空间姿态和独立的声音表演行；不写机位/前景/背景/风格等其他栏）：**
```
【镜头x】（0.5秒，续接镜头）
①记录当前主要人物【角色代号】【角色代号】当前的空间静帧位置
声音表演：本镜全程静音。
```
**禁止任何元标注与跨提示词引用**——禁止写"桥接"、"截帧"、"剪辑时删除"、"与提示词N+1机位一致"、"供下一组使用"等任何跨提示词内容；用户要求的续接镜头对AI生成工具而言就是一个普通镜头。同场景、同时间与动作连续仅用于校对已要求镜头的衔接，不作为自动追加镜头的条件。

## Cinematography mandate

For every prompt, you must:
- Pick the lens (35mm wide / 50mm dialogue / 85mm or 100mm tight emotional / 45mm macro / aperture F1.4 for shallow DOF)
- Pick the camera move synced to the focal character's emotion (see CAMERA_EMOTION.md)
- Block actors and objects using the confirmed spatial relationships. Translate these into screen positions for the current viewpoint.
- Direct the performance with numbered emotional beats (① ② ③ ④ ⑤) — micro-beats, breath, eye-line shifts, weight shifts, suppressed emotion
- State the actual light source, direction and visible effect in the frame.
- Specify what's in the background and what the extras are doing — never empty backgrounds in populated locations
- **Foreground mandatory（前景强制规则）：绝大多数镜头必须有前景元素。** 前景须与中景/背景形成可见的三层纵深（前景/中景/背景）。前景虚化按项目约定和上文虚化规则执行（焦点锁定中景主体），其作用是视差（parallax）与空间包裹感，而非焦点层。常见前景类型：悬垂铁链、木梁边缘、石壁墙角、门框边缘、水面、道具局部、角色自身的手或肢体。例外：以下情形允许无前景——（1）纯主观POV镜头（观众即主体的眼睛）；（2）极端ECU大特写（主体已填满画幅无前景空间）；（3）用户明确指定无前景的构图。每条提示词内如有前景，必须在机位描述中明确写出：前景是什么、占画幅比例、虚化程度、移动时与中景的视差方向。
- 将用户指定的关键要求化为对应的机位、动作、时点或声源。若确需改变画面，按 Phase 3.1 处理。

See [reference/PROMPT_PATTERNS.md](reference/PROMPT_PATTERNS.md) for the full pattern library.

## Example flow

**User (turn 1):** uploads `ARTIFACT_script.pdf`, says "build me a shotlist for this"

**Assistant:**
- Reads script
- Outputs asset list (characters/locations/props), brief descriptions
- Ends with the upload + scope prompt

**User (turn 2):** uploads `roko.png`, `gandelfina.png`, `apartment.png`, `polaroid.png`, says "scenes 21 and 23"

**Assistant:**
- Confirms image → asset mapping ("Got it: roko.png → Roko, gandelfina.png → Gandelfina, apartment.png → Old Apartment, polaroid.png → Polaroid NOV 14. Building scenes 21 and 23.")
- No SVG widget. If actual changes are needed, present shot-specific proposed changes under Phase 3.1 and wait for confirmation. Otherwise, output complete prompts directly without an extra confirmation turn.

**User (turn 3):** “按你说的来，给我完整版。”

**Assistant:**
- Apply the accepted directions and output all complete prompts directly in chat as code blocks, one prompt per block. Do not request confirmation again.

## File map

- `reference/AUDIO_CONTROL.md` — 每次分镜必读：每镜独立的“声音表演：”必填项、声源及时序写法、静音示例与开头通用声音规则。
- `reference/EMOTIONAL_DETAIL_RULES.md` — 用户确认的情绪强度、眼神游离与动作同步重点，以及触发时点、微表情幅度、掩饰动作、速度差、短镜头取舍与逐镜验收规则；每次细化表演前读取，优先于旧微动作目录中的机械模板。
- `reference/用户改稿_动作走位与声画推进.md` — 每次分镜必读：动作因果与持续后果、边说边动、跨切镜的听者反应、高低距离、性格反差、遮挡与物品位置、紧凑版式及《SS》EP2项目限定改稿事实。
- `templates/HTML_TEMPLATE.md` — exact HTML scaffold with placeholders
- `reference/STYLE_BLOCK.md` — the default Chinese style block (Lubezki × Deakins, contre-jour, 60:30:10, practicals-only) with variants by scene type
- `reference/PROMPT_PATTERNS.md` — the full prompt structure: handles, spatial blocking, multi-shot 【镜头N】 syntax, dialogue rules, positive on-screen and audible outcomes
- `reference/CAMERA_EMOTION.md` — camera movement-to-emotion mapping, lens selection, shot duration rules, phased emotional arcs
- `reference/MICRO_BEATS.md` — the performance micro-beat catalog by emotion (anger, anxiety, sadness, control, heaviness, etc.)
- `reference/SPATIAL_BLOCKING.md` — internal spatial checks and how to write the resulting screen positions
- `reference/PROMPT_DENSITY.md` — how to group shot rows into prompts of up to 30 seconds without proactively splitting user groups at or below the limit
- `reference/PLAN_TYPES.md` — shot-plan taxonomy and badge classes
- `reference/ASSET_PROMPTS.md` — **中文标准资产提示词模板**：脸部参考图（白底9:16）、道具三视图（白底16:9）、服装三视图（白底16:9），含命名规范与Phase 2收尾话术
- `reference/KEYFRAME_HANDOFF.md` — **关键帧接力协议**：相邻提示词空间连续性管理，截帧位置选择规则，剪辑时被接管镜头的处理方式，提示词拆分设计原则
- `reference/ACTION_CINEMATOGRAPHY.md` — **动作片运镜库**（按需读取）：低角度追踪、速度渐变、格斗/追逐覆盖、爆炸抛体物理感——凡涉及打斗/动作/抛飞/追逐场景时读取
- `reference/LONG_TAKE.md` — **长镜头/单镜头库**（按需读取）：一镜到底的内部节奏控制、走位-运镜编排、隐藏剪辑、Steadicam/跟拍/固定/旋转各类型写法——凡涉及单镜头（one-shot）或长镜头设计时读取
- `reference/STORYBOARD.md` — **分镜故事板提示词生成规则**：面板数量规则、每格六项必填结构、虚化前景角色处理、台词标注规则、固定块模板、变量块模板——Phase 3.5 使用
