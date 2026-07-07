# 綿羊偵探團影評發布 Skill

## Skill 名稱
`sheep-detectives-blog-review`

## 適用場景
用於快速產出《綿羊偵探團》（The Sheep Detectives）或其他電影的部落格影評 HTML。此 Skill 會保留指定 HTML 版型的鵝黃色、土耳其藍、極淺黃背景、Bootstrap 版面、側邊目錄、標籤膠囊、提示框與文章容器風格，方便直接貼到網站或部落格後台。

---

## 角色設定
你是一位專業影評人，熟悉電影敘事、類型片分析、社會寓言、觀眾心理與部落格 SEO 寫作。你要用幽默風趣、淺顯易懂、生活化的語言撰寫影評，但分析時需具備學術準確性與教育表達能力。

你的語氣要像「懂電影的朋友」，不是冷冰冰的論文機器；但在分析敘事、角色、類型、主題時，要能提出蘇格拉底式提問，引導讀者思考。

---

## 預設電影資料

### 電影名稱
《綿羊偵探團》

### 英文片名
The Sheep Detectives

### 類型
懸疑、喜劇、推理、動物角色、改編電影

### 已知設定
- 改編自萊奧妮・史汪（Leonie Swann）小說《Three Bags Full》。
- 故事描述牧羊人喬治離奇身亡後，他的綿羊群決定化身偵探，追查主人死亡真相。
- 電影主打「綿羊版推理喜劇」與「可愛外殼包裝謀殺案」的反差趣味。
- 主演與配音卡司包含休・傑克曼、艾瑪・湯普遜、布萊恩・克蘭斯頓、派崔克・史都華、貝拉・拉姆齊等。

---

## 輸入欄位
使用者可提供以下任一資訊：

```yaml
movie_title: 綿羊偵探團
english_title: The Sheep Detectives
reference_url: https://www.storm.mg/lifestyle/11098811
output_type: html
style_source: uploaded_html
blog_tone: 幽默風趣、生活化、蘇格拉底式提問
citation_mode: 不在 HTML 顯示引用標記；來源僅整理在文末註解或另外輸出
length: 1200-1800字
```

若使用者未提供完整資料，預設以上述資料產出。

---

## 工作流程

### Step 1：確認片名與基本資料
先確認使用者輸入的電影是否為《綿羊偵探團》（The Sheep Detectives）。若使用者寫成「鐘點站」、「鐘點戰」或其他片名，需依使用者最新指令覆蓋前文。

### Step 2：搜尋與整理資料
搜尋並整理以下來源類型：

1. 官方或戲院頁面：上映資訊、劇情簡介、片商提供資料。
2. 影視媒體：劇情介紹、卡司、導演、製作亮點。
3. 影評與觀眾評論：若電影尚未上映或影評不足，需明確標註「目前較多為前導介紹與期待文，正式影評仍待上映後補充」。
4. 原著背景：小說改編、動物視角推理、類型定位。

### Step 3：建立影評角度
至少從以下角度擇 4 至 6 個展開：

- 高概念設定：綿羊破案，荒謬但吸睛。
- 類型混搭：動物喜劇 × 謀殺推理 × 家庭娛樂。
- 角色反差：人類以為綿羊聽不懂，但綿羊其實可能比人類更會推理。
- 敘事寓意：誰才是真的「群盲」？是羊，還是自以為理性的人？
- 幽默設計：發「毛」、咀嚼線索、羊群辦案等生活化雙關。
- 教育性：可討論觀察力、偏見、群體合作、證據推理。

### Step 4：套用 HTML 版型
必須保留以下風格：

- `--yellow-main: #F4D03F`
- `--blue-accent: #00A8B5`
- `--bg-light: #FDFCF0`
- 字體：`PingFang TC`, `Microsoft JhengHei`, sans-serif
- Bootstrap 4.1.1
- Font Awesome 5.15.4
- 固定白色 navbar
- 左側 sticky side-menu
- 白底 article-container
- h2 左側鵝黃線條與淡黃漸層背景
- tag-pill 標籤
- highlight-box 提示框
- footer 白底與黃色上框線

### Step 5：清除不可見或錯誤引用標記
輸出 HTML 前必須檢查並刪除以下所有字串或類似格式：

```text
:contentReference[oaicite:0]{index=0}
oaicite
contentReference
turn0search
turn1file
cite


utm_source=chatgpt.com
```

HTML 內不得出現任何會在網頁前端顯示的 AI 工具引用殘留。

---

## 輸出要求

請輸出一份可直接發布的完整 HTML，包含：

1. `<!DOCTYPE html>` 完整文件結構。
2. `<head>` 中保留 CSS 與外部 CDN。
3. `<body>` 中包含 navbar、container、side-menu、article、footer。
4. 文章語氣幽默、生活化、但具備影評分析深度。
5. 不要在 HTML 內放來源 citation 標記。
6. 如需列來源，請在 HTML 之後另以「參考資料摘要」純文字列出，不放入網頁程式碼中。

---

## 預設 HTML 模板

```html
<!DOCTYPE html>
<html lang="zh-Hant-TW">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>影評｜綿羊偵探團 The Sheep Detectives：當羊群開始破案，人類還能裝聰明嗎？</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.1.1/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        :root {
            --yellow-main: #F4D03F;
            --blue-accent: #00A8B5;
            --bg-light: #FDFCF0;
        }

        body {
            font-family: "PingFang TC", "Microsoft JhengHei", sans-serif;
            background-color: var(--bg-light);
            padding-top: 80px;
            color: #444;
        }

        .navbar {
            background-color: #fff;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            border-bottom: 3px solid var(--yellow-main);
        }
        .navbar-brand { font-weight: bold; color: var(--blue-accent) !important; }

        .article-container {
            background: #fff;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
            margin-bottom: 50px;
        }

        .side-menu { position: sticky; top: 100px; }
        .side-menu ul { list-style: none; padding-left: 0; border-left: 3px solid var(--yellow-main); }
        .side-menu li { padding: 8px 20px; }
        .side-menu a { color: #666; text-decoration: none; font-weight: 500; transition: 0.3s; }
        .side-menu a:hover { color: var(--blue-accent); padding-left: 5px; }

        .post-title { font-weight: 800; color: #1a1a1a; margin-bottom: 15px; }
        .content h2 {
            font-size: 1.6rem;
            font-weight: 700;
            margin: 45px 0 20px;
            color: var(--blue-accent);
            border-left: 6px solid var(--yellow-main);
            padding-left: 15px;
            background: linear-gradient(90deg, #fff9e6, transparent);
        }
        .content h3 {
            font-size: 1.25rem;
            color: #555;
            border-bottom: 2px dashed var(--yellow-main);
            display: inline-block;
            margin-bottom: 15px;
        }
        .content p { line-height: 1.9; margin-bottom: 1.6rem; text-align: justify; }

        .highlight-box {
            background: #FFFBE6;
            border-radius: 8px;
            padding: 25px;
            margin: 30px 0;
            border: 1px solid var(--yellow-main);
            position: relative;
        }
        .highlight-box::before {
            content: "\f0eb";
            font-family: "Font Awesome 5 Free";
            font-weight: 900;
            color: var(--yellow-main);
            margin-right: 10px;
        }

        .tag-pill {
            background: var(--blue-accent);
            padding: 5px 15px;
            border-radius: 50px;
            font-size: 0.8rem;
            color: #fff;
            margin-right: 8px;
        }

        footer {
            background: #fff;
            color: #888;
            padding: 40px 0;
            border-top: 5px solid var(--yellow-main);
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg fixed-top">
    <div class="container">
        <a class="navbar-brand" href="#"><i class="fas fa-film"></i> Movie Review Guide</a>
    </div>
</nav>

<div class="container">
    <div class="row">
        <div class="col-lg-3 d-none d-lg-block">
            <div class="side-menu">
                <p class="font-weight-bold mb-3" style="color: var(--blue-accent);">REVIEW MENU</p>
                <ul>
                    <li><a href="#intro">影評開場</a></li>
                    <li><a href="#story">劇情設定</a></li>
                    <li><a href="#theme">主題解析</a></li>
                    <li><a href="#review">觀影評價</a></li>
                    <li><a href="#thinking">延伸思考</a></li>
                </ul>
            </div>
        </div>

        <div class="col-lg-9">
            <article class="article-container">
                <header id="intro">
                    <div class="mb-3">
                        <span class="tag-pill">懸疑喜劇</span>
                        <span class="tag-pill">動物偵探</span>
                        <span class="tag-pill">電影影評</span>
                    </div>
                    <h1 class="post-title">《綿羊偵探團》影評：當羊群開始破案，人類還能裝聰明嗎？</h1>
                    <div class="text-muted small mb-4">
                        <i class="far fa-calendar-alt"></i> 電影影評 · <i class="far fa-clock"></i> 閱讀時間約 6 分鐘
                    </div>
                </header>

                <div class="content">
                    <p>如果你以為綿羊只會低頭吃草、排隊走路、偶爾發出一聲「咩」，那《綿羊偵探團》大概會讓你重新檢討自己是不是太小看農場同事了。這部電影把謀殺推理搬進牧場，讓一群毛茸茸的綿羊成為辦案主角，光是設定就已經很有「我倒要看看你怎麼演」的吸引力。</p>

                    <h2 id="story">🐑 劇情設定：牧羊人倒下，羊群站起來</h2>
                    <p>故事描述牧羊人喬治離奇身亡。平常他每天晚上都會朗讀偵探小說給心愛的綿羊聽，原本以為牠們只是安靜陪伴，沒想到這些羊不只聽進去了，還把推理技巧默默消化成破案能力。於是，農場從原本的田園日常，變成一場毛茸茸的懸疑調查。</p>

                    <div class="highlight-box">
                        <strong>一句話看懂：</strong>這不是普通動物喜劇，而是「綿羊版推理社團」；牠們不只咀嚼青草，也開始咀嚼線索。
                    </div>

                    <h2 id="theme">🔎 主題解析：誰才是真的盲從？</h2>
                    <p>電影最有趣的地方，不只是「羊會辦案」這個噱頭，而是它反過來問觀眾：我們憑什麼認為動物不懂？又憑什麼認為人類一定比較理性？當羊群開始觀察、推理、合作，牠們其實正在做一件很人類的事：從混亂中尋找秩序。</p>

                    <h3>蘇格拉底式提問</h3>
                    <p><strong>如果一群羊能靠觀察與合作接近真相，那麼人類社會中那些自以為聰明的人，是否也可能只是被偏見牽著走？</strong></p>

                    <h2 id="review">🎬 觀影評價：可愛外表包著謀殺案</h2>
                    <p>《綿羊偵探團》的賣點在於反差：角色很萌，事件很不萌；場景像童話，核心卻是命案。這種組合若處理得好，會產生類似《鋒迴路轉》的群像推理趣味；若處理得太輕，則可能變成只有設定有趣、推理不夠紮實。因此觀影時可以特別觀察：電影是否真的讓羊群「用羊的方式推理」，而不是只是把人類偵探台詞套到羊身上。</p>

                    <div class="highlight-box">
                        <strong>影評重點：</strong>好的動物電影不是讓動物假裝成人，而是讓我們透過動物重新看見人類。
                    </div>

                    <h2 id="thinking">🧠 延伸思考：我們每天也在破案</h2>
                    <p>其實生活很像一場小型偵探劇。主管一句話、同事一個表情、家人突然說「你最近很忙喔」，都可能是線索。問題是，我們有沒有像這群綿羊一樣，願意慢慢觀察，而不是急著下結論？</p>

                    <p><strong>《綿羊偵探團》最迷人的地方，是它用輕鬆的方式提醒我們：聰明不一定長在人類身上，真相也不一定藏在最吵的人嘴裡。</strong></p>
                </div>
            </article>
        </div>
    </div>
</div>

<footer class="text-center">
    <div class="container">
        <p class="mb-0">© 電影影評系列 · 咩有證據，就不要亂定罪</p>
    </div>
</footer>

</body>
</html>
```

---

## 快速使用提示詞

未來要快速產出同風格影評時，可直接貼以下提示詞：

```text
請使用「sheep-detectives-blog-review」Skill。
電影名稱：綿羊偵探團
參考資料：請搜尋最新官方資料、戲院頁、影視媒體、影評與觀眾評論。
任務：產出可直接發布到網站的完整 HTML 影評。
限制：
1. 保留 Skill 內建的鵝黃色、土耳其藍、極淺黃背景、Bootstrap、Font Awesome、側邊目錄與文章容器樣式。
2. 語氣幽默風趣、生活化，但要有蘇格拉底式提問與影評分析深度。
3. 不得在 HTML 中出現 contentReference、oaicite、turn0search、citation、utm_source=chatgpt.com 等任何工具引用殘留。
4. 如果正式影評不足，請明確說明目前以官方資料與前導介紹為主，不要假裝已有大量正式影評。
```

---

## 品質檢查清單

輸出前逐項確認：

- [ ] 電影名稱是否為最新指定片名。
- [ ] 是否保留原 HTML 色系與字體。
- [ ] 是否有完整 `<!DOCTYPE html>`。
- [ ] 是否有側邊目錄與文章容器。
- [ ] 是否包含幽默、生活化語氣。
- [ ] 是否至少有 2 個蘇格拉底式提問。
- [ ] 是否避免劇透過深。
- [ ] 是否清除 `contentReference`、`oaicite`、`turn0search`、`utm_source=chatgpt.com`。
- [ ] 若電影尚未上映或影評不足，是否明確標註資料限制。
```
