# Cloudflare Workers 上線說明

## 部署目標

- Worker：`proud-shadow-6cf0`
- 公開網址：`https://proud-shadow-6cf0.ed911ed2007.workers.dev/`
- 靜態網站目錄：`site/`
- Wrangler 設定：`wrangler.jsonc`

## GitHub + Cloudflare Git 整合

目前這台機器的 npm registry 連線不穩，直接用 `npx wrangler deploy` 會卡在下載 Wrangler。建議改用 Cloudflare Workers Git integration：

1. 將本專案 push 到 GitHub repository。
2. 到 Cloudflare Dashboard 的 Workers & Pages。
3. 開啟既有 Worker：`proud-shadow-6cf0`。
4. 進入 Settings -> Builds。
5. 選擇 Connect，連接 GitHub repository。
6. Build/deploy 設定使用 repo 根目錄的 `wrangler.jsonc`。
7. 後續 push 到 GitHub 後，Cloudflare 會自動 build 並部署到既有 Worker。

### Builds 設定欄位

請確認 Cloudflare Dashboard 的 Builds 設定不要把 commit 訊息填到 Build command。

正確設定：

```text
Repository: ed911ed2007-beep/Vlog
Branch: main
Root directory: /
Build command: 留空
Deploy command: 留空或使用 Cloudflare 預設
Wrangler config path: wrangler.jsonc
```

如果 Cloudflare 介面強制要求 Build command，使用 no-op：

```sh
true
```

錯誤範例：

```text
Build command: cdc5b13 Publish Vlog site for Cloudflare Workers
```

這會讓 Cloudflare 執行 `cdc5b13`，並出現：

```text
/bin/sh: 1: cdc5b13: not found
```

## Wrangler 設定重點

`wrangler.jsonc` 必須保留：

```jsonc
{
  "name": "proud-shadow-6cf0",
  "compatibility_date": "2026-07-07",
  "assets": {
    "directory": "./site"
  }
}
```

Cloudflare Workers Git integration 要求 Dashboard 裡的 Worker 名稱與 Wrangler 設定檔的 `name` 一致，否則 build 會失敗。

## 維持一週一篇

1. 週一從 `部落客專案管理/05_題材庫/題材池.md` 選題。
2. 週二到週四完成 `部落客專案管理/02_每週流程/本週草稿` 的文章。
3. 發布前把草稿整理成 `site/posts/` 下的新 HTML 頁面。
4. 在 `site/index.html` 新增文章卡片。
5. Push 到 GitHub，自動觸發 Cloudflare Workers build。

## 下一步

- 登入 GitHub CLI 或提供 GitHub repository URL。
- Push `main` 到 GitHub。
- 在 Cloudflare 既有 Worker 的 Builds 頁面連接該 repo。
