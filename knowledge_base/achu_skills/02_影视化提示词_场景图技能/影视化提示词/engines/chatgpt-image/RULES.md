# ChatGPT GPT Image 2 图像提示词规则

> 引擎定位：OpenAI **GPT Image 2**（ChatGPT 内置画图 / `gpt-image-2`）——指令遵循极强、**文字渲染最准**、带 **Thinking 模式**可在出图前规划，从而在一条提示里保持**多张图（最多约 8 张）角色与场景连贯**（漫画格、分镜序列）。是"带版式文字"和"成套连贯分镜"的首选。
> 适用任务：单张静帧、带精确文案的海报/广告/UI/信息图、漫画分格、**连贯分镜序列**、参考图编辑。
> 关键事实（截至 2026 官方/社区指南）：原生最高约 2K；画幅灵活 1:1 / 3:4 / 4:3 / 9:16 / 16:9 / 3:1 / 1:3（边长为 16 的倍数）；Thinking 模式下单条可产出多张风格一致的图。

---

## 一、与另外两引擎的根本区别

| 维度 | Seedance（视频） | Nano Banana（图像） | **GPT Image 2（图像）** |
|------|------|------|------|
| 句法 | 逗号分层 | 正向叙事整段 | **分段标签结构**，按段换行 |
| 文字 | 弱 | 强 | **最强、最准** |
| 负向 | 必加 | 不用 | **放结尾 Constraint 段做精确约束** |
| 连贯多图 | 多镜需手动连戏 | 靠参考图 | **Thinking 一条出整组连贯图** |
| 用途暗示 | — | — | **声明用途**（广告/UI/信息图）会切换"模式"与精细度 |

---

## 二、核心结构：分段五段式

GPT Image 2 吃**结构**。把提示按固定顺序分段，每段 1–2 句，**段间换行**（提示一旦超过一小段就别写成一坨）：

```
Scene      —— 背景/环境/整体氛围
Subject    —— 主体是谁/是什么，关键身份特征
Detail     —— 服装/材质/动作/道具等具体细节
Lighting   —— 光线与调色（从风格库取）
Constraint —— 约束：画幅、用途、文字要求、要避免的歧义
```

**示例：**
```
Scene: A rain-slicked neon-lit Hong Kong alley at night, steam rising from vents,
reflections pooling on wet asphalt.
Subject: A lone woman in her late 20s in a red qipao, looking back over her shoulder.
Detail: Wet hair strands on her cheek, a glowing cigarette, a vintage handbag;
distant noodle-shop signage in soft bokeh.
Lighting: Warm sodium-orange practicals against cool neon blue, high contrast,
cinematic teal-and-orange grade, 35mm film grain.
Constraint: 9:16 vertical, photographic realism, editorial film-still look,
single subject in frame.
```

> 声明用途能定调："a polished commercial ad", "a flat infographic", "a UI mockup", "a film still"——它会切换输出的精细度与风格。

---

## 三、文字渲染（GPT Image 2 最强项）

做海报/广告/封面/信息图时，文字这样写：

- **准确文字加引号**：`the headline "Welcome to 2026"`。
- **指定位置 + 样式**：`centered at the bottom, bold sans-serif, white text on black, large size`。
- **加约束防出错**：`render the text verbatim, no extra words, no duplicate text, no misspellings`。
- **先简后繁**：复杂版式前，先用简单短语测准字体与排版，再叠加。

**示例（带版式）：**
```
Scene: A minimalist beauty-product hero shot on a warm studio gradient.
Subject: A sleek nude-colored moisturizer jar, soft radiant lighting.
Detail: Three lines of text beside the product.
Lighting: Soft three-point studio light, gentle reflections.
Constraint: Render exactly — line 1 "GLOW" in elegant brush script;
line 2 "10% OFF" in heavy blocky Impact; line 3 "Your First Order" in thin Century Gothic.
Verbatim text, no extra words, no duplicates. 4:5 aspect ratio.
```

---

## 四、参考图用法

给参考图时，告诉模型三件事：**①每张图扮演什么角色 ②什么必须保留 ③什么要改**。别只丢一张图说"照这个来"。

```
Reference: Image 1 is the identity reference — preserve this exact face and hairstyle.
Image 2 is the style reference — adopt its color palette and lighting only.
Change: Place the person from Image 1 into a snowy mountain village at dusk,
in the visual style of Image 2. Keep identity, change wardrobe to a winter coat.
```

要点：**身份与风格分离**——明确哪张定"人是谁"、哪张定"看起来像什么"，并给出输出格式/画幅。

---

## 五、连贯分镜序列（Thinking 模式，本引擎独有优势）

开启 Thinking 模式后，模型出图前先规划，可在一条提示里保持**多张图（约 8 张）角色设计、光线、布景连贯**——天然适合漫画分格与分镜序列。

写法：在一条提示里描述整组，**先建立全局设定（人物+风格+光线），再逐格给画面**：

```
Style bible (keep consistent across all panels): protagonist = a young courier with a
red scarf and silver bike; muted teal-orange cinematic grade; overcast soft light;
35mm film-still look; 16:9.

Panel 1 — Establishing: the courier rides into an empty foggy industrial district at dawn.
Panel 2 — Action: he skids to a stop, looking at a glowing package on the ground.
Panel 3 — Emotion: tight shot on his uncertain face, breath visible in cold air.
Keep the character, wardrobe, color grade and lighting identical across all three panels.
```

> 这套"先 style bible 再逐格"的写法，直接对接 `storyboard/WORKFLOW.md`：GPT Image 2 出连贯关键帧 → 交给 Seedance 做图生视频。

---

## 六、调用共享风格库

命中风格关键词时读 `libraries/` 对应库，把美学锚点填进**五段式的 Lighting 段和 Style/Constraint 段**：

```
1. libraries/00_总目录.md 关键词→库映射，定主库
2. 提取美学（镜头/光线/调色/构图）
3. 分配到五段：Subject/Detail 放主体与材质，Lighting 放光与调色，
   Constraint 放画幅+用途+文字+要避免的歧义
4. 风格库里 Seedance 式的负向约束 → 改写为 Constraint 段的精确正向约束
```

---

## 七、输出格式

```markdown
## 图像提示词输出（GPT Image 2）

**需求理解：**[一句话确认]
**画幅 / 用途：**[如 16:9，电影剧照 / 广告 / 信息图]
**调用库：**[主库 +辅库（如有）]

---

### 基础版（五段精简）
[英文五段式提示词]

### 标准版（完整五段 + 光线调色）
[英文五段式提示词]

### 增强版（+ 精确文字/版式 或 多格分镜）
[英文五段式提示词]

---

**文字渲染说明（如有）：** [引用的准确文案 + 字体/位置]
**参考图用法（如有）：** [每张角色 + 保留/改动]
**使用建议：** [如"成套分镜开 Thinking，先写 style bible 再逐格"]
```

---

## 八、常见问题快速修复

| 问题 | 修复方向 |
|------|---------|
| 文字拼错/多字 | 引号给准确文案 + `render verbatim, no extra words, no duplicate text`；先测简单短语 |
| 画面太杂/抓不住重点 | 拆成清晰五段，每段 1–2 句，别写成一坨 |
| 风格不到位 | 在 Constraint 声明用途（film still / ad），Lighting 段引用具体调色 |
| 分镜各格人物/色调不一致 | 开 Thinking，开头写 style bible，结尾强调 `keep character/grade identical across panels` |
| 参考图没起作用 | 标明每张角色、分离身份与风格、写清保留 vs 改动 |

> 做分镜关键帧时，本规则与 `storyboard/WORKFLOW.md` 配合使用。
