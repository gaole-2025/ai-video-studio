# Nano Banana / Nano Banana Pro 图像提示词规则

> ⚠️ **用户语言偏好（已锁定）：Banana 图像提示词一律以中文输出。**

> 引擎定位：Google **Nano Banana**（Gemini 3.1 Flash Image，即 Nano Banana 2）与 **Nano Banana Pro**（Gemini 3 Pro Image）——基于 Gemini 3 的图像**生成 + 编辑**模型，先理解再出图，强在角色一致性、多图融合、实景知识与文字渲染。
> 适用任务：单张静帧、海报、产品图、人物角色图、**分镜关键帧**、图像编辑（换装/换景/局部修改）。
> 关键事实（截至 2026-03 官方指南）：支持画幅 1:1 / 3:2 / 2:3 / 3:4 / 4:3 / 4:5 / 5:4 / 9:16 / 16:9 / 21:9；分辨率 1K/2K/4K；单条提示最多混入 **14 张参考图**；知识截止 2025-01 且可联网检索；自带 SynthID 水印与 C2PA 凭证。

---

## 一、与 Seedance 的根本区别（务必先记住）

| 维度 | Seedance（视频） | **Nano Banana（图像）** |
|------|------------------|------------------------|
| 句法 | 分层堆叠 + 逗号 | **叙事化完整句子**，像给导演讲画面 |
| 负向词 | 必加一长串 | **几乎不用**——改成正向描述 |
| 开头 | 设备/焦距 | **强动词**（Create / Generate / Transform / Place…） |
| 运镜/帧率/音频 | 核心 | **无**（静帧没有时间维度） |
| 一致性手段 | 负向约束防漂移 | **参考图 + 明确"保留什么"** |

**最重要的一条：用正向框架描述。** 不要写 "no cars, no people"，要写 "an empty quiet street"。Nano Banana 对"要什么"的响应远好于"不要什么"。

---

## 一（补）、默认真实化锚点（图像任务）

所有 Nano Banana 图像提示词（生成或编辑），除非用户明确要求绘画、动漫、插画、概念艺术等非真实风格，否则在中文叙事正文末尾统一附加以下真实化锚点：

```
photorealistic location still, practical set, ARRI Alexa, Cooke S4, subtle film grain, no digital painting feel
```

这一锚点用于锁定照片级电影剧照质感，**不单独作为建议出现**，直接写入每次生成的增强版提示词中。

---

## 二、五个提示框架（按任务选）

### 框架 1：纯文生图（无参考图）

你就是导演，用叙事句子描述场景，别堆关键词。

**公式：** `[主体 Subject] + [动作 Action] + [场景/环境 Location] + [构图 Composition] + [风格 Style]`

**示例：**
```
A striking fashion model wearing a tailored brown wool dress, sleek leather boots,
holding a structured handbag, posing with a confident statuesque stance slightly turned,
against a seamless deep cherry-red studio backdrop. Medium-full shot, center-framed.
Fashion-magazine editorial style, shot on medium-format analog film,
pronounced grain, high saturation, cinematic lighting.
```

### 框架 2：多模态生成（带参考图）——角色/产品一致性核心手段

**公式：** `[参考图说明] + [关系指令：每张图扮演什么角色] + [新场景]`

要点：上传多张图时，**逐张说明它的作用**——哪张是人物身份参考、哪张是姿势参考、哪张是风格参考。

**示例：**
```
Using the attached photo (Image 1) as the exact character reference — keep this person's
face, hair, and build identical — and the attached pose sketch (Image 2) as the pose,
place the character in a rain-soaked neon-lit Hong Kong alley at night, cinematic 9:16 framing.
```

> 角色一致性进阶：Pro 用"多镜参考"锁定五官/疤痕/发型；先固定脸部特征，再换服装/场景。配合固定 seed 可达极高一致性。一个项目里所有分镜帧都引用同一张身份参考图，是保持人物连贯的最稳做法。

### 框架 3：图像编辑（对已有图改动）

心态和生成不同：你已有底图，提示要聚焦**改什么 + 保留什么**。

- **对话式微调**（无新参考图）：直接说改动，如 `Remove the man on the left, keep everything else exactly the same`。语义遮罩——用文字圈定要改的区域，明确"其余不变"。
- **加元素/风格迁移**（有新参考图）：上传底图 + 物体图让其融合；或上传一张图要求"保留内容、换成 XX 画风"（如把街景变梵高风）。

**编辑铁律：明确写出"什么保持不变"**，否则模型会顺手改动你不想动的地方。

### 框架 4：实景检索生成（联网）

让模型先取真实数据再可视化。**公式：** `[检索请求] + [分析任务] + [视觉转化]`。例：`Search current weather in Tokyo, and if it's raining render the scene grey and wet, visualized as a miniature city inside a glass cup.` 用于需要真实地标/天气/数据的图。

### 框架 5：文字渲染与本地化（Banana 强项）

做海报、产品图、信息图时：

- **目标文字用引号**：`the words "URBAN EXPLORER"`。
- **指定字体风格**：`in a bold white sans-serif font` / `Century Gothic`。
- **多语言**：提示用中文写，指定输出语言，如 `render the text in Korean and Arabic`。
- **文字优先技巧**：先和模型对话敲定文案，再让它把这段文字放进图里，准确率更高。

---

## 三、像创意总监一样下指令（质感四要素）

从风格库取来的美学，落到 Nano Banana 时按这四类细化（对应 `libraries/00_摄影语言参考库.md` 的光线/镜头/调色/质感章节）：

1. **设计光线**：`three-point softbox setup` / `chiaroscuro, harsh high contrast` / `golden-hour backlight, long shadows`。
2. **指定相机镜头**：用具体硬件改变画面 DNA——`shot on GoPro`（沉浸畸变）/ `Fujifilm`（真实色彩科学）/ `disposable camera`（怀旧闪光）；`low-angle, shallow depth of field f/1.8` / `wide-angle` / `macro lens`。
3. **定调色与胶片**：`as if on 1980s color film, slightly grainy` / `cinematic color grading, muted teal tones`。
4. **强调材质**：别只说"西装"，说 `navy-blue tweed`；别只说"盔甲"，说 `ornate elven plate armor etched with silver-leaf patterns`。

> 这就是"复用风格库"的方式：从 `libraries/风格美学/18_王家卫风格库.md` 拿到"霓虹暖调 + 步印拖影 + 孤独构图"的美学，在 Banana 里写成一段正向叙事 + 光线/镜头/调色/材质四要素，而不是 Seedance 那种逗号分层。

---

## 四、调用共享风格库

命中风格关键词时，读 `libraries/` 对应库，把其中的**镜头/光线/调色/构图描述**翻译成 Banana 的正向叙事句。流程：

```
1. 看 libraries/00_总目录.md 的关键词→库映射，定主库（+辅库可选）
2. 打开对应库，提取美学锚点（不要照搬 Seedance 的逗号串和负向约束）
3. 用框架1或2组织成叙事句，叠加创意总监四要素
4. 末尾不写负向词；想排除某物就正向描述替代物
```

---

## 四（补）、导演/艺术家风格显式署名

当提示词**参照某位导演或艺术家的风格库**（如斯皮尔伯格、黑泽明、王家卫、泰伦斯·马力克等）时，**必须在该段提示词中显式写出导演/艺术家的名字**，作为风格锚点锁定模型理解。

**写法示例：**

```
…整体像 Steven Spielberg 镜头下的冒险奇观电影静帧。
…呈现出 Akira Kurosawa 式的暴雨森林追逐美学。
…画面带有 Wong Kar-wai 的霓虹暖调与孤独构图。
…具有 Terrence Malick 的诗意自然光与漂浮镜头感。
```

> 不要只在「调用库」里写导演名，也不要只在需求理解里提及；导演/艺术家名字要作为完整叙事句的一部分，出现在增强版提示词正文中，便于模型直接识别风格来源。

---

## 五、输出格式

```markdown
## 图像提示词输出（Nano Banana）

**需求理解：**[一句话确认]
**画幅 / 模式：**[如 9:16，文生图 / 带参考图编辑]
**调用库：**[主库 +辅库（如有）]

---

### 增强版（完整四要素 + 极致细节）
[中文叙事提示词]

---

**参考图用法（如需角色一致）：** [说明该上传几张、各自角色]
**关键参数说明：** 🎬 镜头 / 💡 光线 / 🎨 调色 / 🧵 材质
**使用建议：** [如"做分镜就固定同一张身份参考图 + 同一 seed"]
```

---

## 六、常见问题快速修复

| 问题 | 修复方向（正向写法） |
|------|---------------------|
| 人物换图后脸变了 | 上传身份参考图并写 `keep this exact face, hair and build`；固定 seed |
| 想去掉某物却影响整图 | 改成描述"留下的状态"，如 `a clean empty desk` 而非 `no clutter` |
| 文字乱/拼错 | 用引号给准确文字 + 指定字体；先对话敲定文案再出图 |
| 风格不够浓 | 加创意总监四要素（光线/相机/调色/材质），引用具体胶片或导演美学 |
| 多人合影一致性差 | 逐张标注参考图角色，用 Pro 的多镜参考，必要时分步合成 |

> 做分镜关键帧时，本规则与 `storyboard/WORKFLOW.md` 配合使用。
