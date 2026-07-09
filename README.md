# Vlog Blog Repo

這個 repo 是可直接部署到 Cloudflare Workers 靜態資產的個人部落格專案。

## 主要目錄
- `site/`：正式網站內容與靜態頁面
- `site/posts/`：文章頁面
- `site/assets/`：樣式資源
- `部落客專案管理/`：選題、草稿、內容日曆與每週流程

## 部署重點
- 平台：Cloudflare Workers
- Worker：`proud-shadow-6cf0`
- 靜態網站目錄：`site`
- 設定檔：`wrangler.jsonc`

## 維持一週一篇
1. 從 `部落客專案管理/05_題材庫/題材池.md` 選題。
2. 在 `部落客專案管理/02_每週流程/本週草稿/` 完成草稿。
3. 把文章整理成 `site/posts/` 下的新 HTML。
4. 更新 `site/index.html` 首頁文章清單。
5. Push 到 GitHub，讓 Cloudflare Workers Git integration 自動部署。

更完整的部署說明在 `site/README_DEPLOY.md`。
