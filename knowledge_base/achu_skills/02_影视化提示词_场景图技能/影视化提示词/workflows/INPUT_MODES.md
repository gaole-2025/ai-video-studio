# 三种输入起点（跨引擎通用）

> 这一层回答的是：**用户手上有什么 → 怎么变成 prompt**。它和「用哪个引擎」是两条正交的轴——先定起点（A/B/C），再按目标引擎（Seedance / Banana / GPT Image）的 `RULES.md` 落成对应语法。
> 三种起点天然成链：**A 反推**出风格卡 →喂给 **B（描述+风格）** 或 **C（垫图+风格）**。

| 起点 | 用户手上有 | 想要 | 段落 |
|------|-----------|------|------|
| **A 反推** | 一张参考图 | 提取它的风格，变成可复用风格词 | 见下「A」 |
| **B 描述+风格** | 文字想法 + 一个风格 | 把风格套到新内容上出 prompt | 见下「B」 |
| **C 垫图+风格** | 一张垫图 + 风格词 | 锁构图/主体，换风格出图生图 prompt | 见下「C」 |

---

## A · 反推：参考图 → 风格卡

**场景：** 用户发一张图说"我要这个风格/这种感觉"。任务是把这张图**拆解**成结构化的英文风格词，并标注它最接近哪个风格库，方便后续复用。

**怎么做：** 直接观察这张图，按下面 9 个维度逐项提取（词汇对齐 `../libraries/00_摄影语言参考库.md`，这样提取出的词能直接插进各引擎的 prompt）：

```
□ 主体/题材    Subject —— 画的是谁/什么，人物/产品/场景
□ 构图/景别    Composition & shot size —— 三分/中心/对称；特写/中景/远景
□ 镜头/视角    Lens & angle —— 推测焦距(广角/标准/长焦)、机位高低、透视
□ 景深         Depth of field —— 浅/深、散景形态
□ 光线         Lighting —— 方向/质地/时段(硬光/柔光/逆光/黄金时刻/霓虹)
□ 色调/调色    Color grade —— 色温、对比、主色、teal-orange/漂白/单色等
□ 质感/介质    Texture & medium —— 胶片颗粒/数码/绘画/3D；具体胶片或相机感
□ 氛围/情绪    Mood —— 一两个情绪词
□ 风格锚点     Style anchor —— 像哪位导演/流派/平台（对照风格库）
```

**输出：风格卡（Style Card）** —— 一段可复用的英文风格描述 + 库归属：

```markdown
## 风格卡

**英文风格词（可直接复用）：**
[shot type], [lens feel], [lighting], [color grade], [texture/film stock], [mood], in the style of [anchor].
> 例：medium close-up, ~85mm shallow depth of field, warm sodium-orange neon backlight,
> teal-and-orange cinematic grade, 35mm film grain, longing melancholic mood,
> in the style of Wong Kar-wai.

**最接近的风格库：** `libraries/风格美学/18_王家卫风格库.md`（可去取更多精细参数）
**辅助维度：** [如夜景低光 → libraries/拍摄场景/10_夜景低光库.md]
```

> 反推只负责"提取风格"，不替用户编造主体细节。提取完，问一句用户接下来要做什么——套到新内容（→B）还是改造一张垫图（→C）。

---

## B · 描述 + 风格 → Prompt

**场景：** 用户给一段文字想法（新主体/新场景）+ 一个风格来源。风格可来自：①A 的风格卡 ②某个风格库 ③指名导演/平台。**没有底图约束构图**——这是纯文生图/文生视频。

**怎么做：**

```
1. 取"内容"：用户描述的主体 + 动作 + 场景
2. 取"风格"：风格卡 / 风格库的美学锚点（光线/调色/镜头/质感）
3. 按目标引擎语法合成：
   - Seedance(视频) → 分层 + 负向约束，见 engines/seedance/RULES.md
   - Banana(图像)   → 正向叙事句，见 engines/banana/RULES.md 框架1
   - GPT Image(图像)→ 五段式，风格填进 Lighting/Style 段，见 engines/chatgpt-image/RULES.md
4. 内容词用用户的，风格词用风格卡的——别让风格盖过主体身份
```

**示例（GPT Image，把王家卫风格卡套到"雨夜便利店男人"）：**
```
Scene: A 24-hour convenience store at night, rain streaking the windows.
Subject: A tired man in his 30s in a wrinkled shirt, holding a canned drink, gazing out.
Detail: Fluorescent store light vs neon glow outside, wet reflections.
Lighting: Warm sodium-orange neon against cool interior, high contrast, teal-and-orange grade, 35mm grain.
Constraint: 9:16, cinematic film-still, longing melancholic mood, single subject.
```

---

## C · 垫图 + 风格词 → Prompt

**场景：** 用户给一张**垫图**（提供构图/主体/姿势/布局）+ 风格词，要"保留这张图的骨架，换成某风格"。这是**图生图 / 参考图 / 图生视频**，不是从零生成。

**怎么做：核心是讲清三件事——保留什么、套什么风格、改什么。**

```
1. 判断垫图提供的是什么：构图？主体身份？姿势？整体布局？
2. 取风格词（风格卡 / 风格库）
3. 按目标引擎的"参考图框架"落成 prompt：
   - Banana    → 框架2/3：标注垫图角色 + "keep [构图/主体]" + 套风格 + 改动项
   - GPT Image → 参考图标注：Image 1 = 构图/身份参考(preserve) + 风格(adopt) + change
   - Seedance  → 图生视频：以垫图为首帧 + 运镜/动作 + 负向约束锁首帧
4. 明确写"什么不变"，否则会被顺手改掉
```

**示例（Banana，垫图定构图+人物，套赛博朋克风格）：**
```
Using the attached image as the composition and character reference — keep the exact pose,
framing, and the person's face and build. Restyle the scene into cyberpunk neon: rain-soaked
street, holographic signage, teal-and-magenta neon grade, wet reflections, cinematic 16:9.
Keep the subject identity unchanged; only change the environment and color treatment.
```

**示例（Seedance，垫图当首帧做图生视频）：**
```
[Use the attached frame as the first frame] slow dolly-in, the subject turns head slightly,
neon reflections shimmer on wet ground, warm-cool contrast maintained, 24fps cinematic.
Negative: no face morphing, locked stable background, maintain strict subject consistency,
do not deviate from the first frame composition.
```

---

## 路由速记

```
用户发图 + "我要这个风格"            → A 反推 → 出风格卡
用户给想法 + 风格(卡/库/导演)        → B → 按引擎语法合成
用户给垫图 + 风格词                  → C → 按引擎参考图框架合成
A 出的风格卡，可直接作为 B/C 的风格输入
```

> 三种起点定完后，**仍要选引擎**：静帧用 Banana/GPT Image，视频用 Seedance，成套分镜走 `storyboard/WORKFLOW.md`。风格归属与精细参数去 `libraries/`。
