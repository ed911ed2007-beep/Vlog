# Vlog 專案交接摘要

更新日期：2026-03-13

## 目前完成狀態
- 已建立可部署的靜態網站目錄：`site/`
- 已完成首頁：`site/index.html`
- 已完成文章頁：
  - `site/posts/macau-coloane-day-trip.html`
  - `site/posts/in-time-review.html`
- 已完成站點樣式：`site/assets/styles.css`
- 已完成 Cloudflare Pages 部署說明：`site/README_DEPLOY.md`
- 已整理內容營運資料：
  - `部落客專案管理/01_內容日曆/內容日曆_12週.csv`
  - `部落客專案管理/02_每週流程/本週草稿/post_2026-03-13.md`
  - `部落客專案管理/02_每週流程/本週草稿/post_2026-03-20.md`
  - `部落客專案管理/05_題材庫/題材池.md`

## Git 狀態
- Repository 已初始化
- 目前分支：`main`
- 最新 commit：`67ba2af`
- Commit 訊息：`Initial blog site and content workflow`
- Git author：
  - `鐵幕十行`
  - `ed911ed2000@yahoo.com.tw`

## 部署設定
- 建議平台：Cloudflare Pages
- Framework preset：`None`
- Build command：留空
- Output directory：`site`

## 下次直接接續的工作
1. 建立 GitHub repository。
2. 設定 `origin` remote。
3. Push `main` 到 GitHub。
4. 在 Cloudflare Pages 連 GitHub repo 並指定 `site` 為輸出目錄。
5. 把 `部落客專案管理/02_每週流程/本週草稿/post_2026-03-20.md` 轉成正式文章頁。
6. 更新 `site/index.html`，把新文章卡片加進首頁。

## 建議固定週更流程
1. 週一從 `題材池.md` 選題。
2. 週二到週四完成本週草稿。
3. 週四把草稿轉成 `site/posts/` HTML 頁面。
4. 週五 push 到 GitHub，自動部署上線。

## 備註
- Windows PowerShell 直接讀 UTF-8 檔時可能顯示亂碼，但用 UTF-8 方式讀取內容是正常的。
- 目前尚未設定 GitHub remote，因此還沒真正推上遠端。
