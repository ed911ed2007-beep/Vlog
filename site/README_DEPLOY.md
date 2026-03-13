# Cloudflare Pages 上線說明

## 部署根目錄
- `site/`

## 建議設定
- Provider: GitHub
- Framework preset: `None`
- Build command: 留空
- Output directory: `site`

## 上線步驟
1. 把 `D:\Edward的資料夾\h.EMBA\homework\Vlog` 放進 GitHub repository。
2. 到 Cloudflare Pages 建立新專案並連上該 repo。
3. 部署設定填入上面的值。
4. 第一次部署成功後，綁定自己的網域。

## 維持一週一篇
1. 週一從 `部落客專案管理\05_題材庫\題材池.md` 選題。
2. 週二到週四完成 `部落客專案管理\02_每週流程\本週草稿` 的文章。
3. 發布前把草稿整理成 `site/posts/` 下的一個新 HTML 頁面。
4. 在 `site/index.html` 新增一張文章卡片。
5. Push 到 GitHub，Cloudflare Pages 會自動重新部署。

## 下一步
- 把 `post_2026-03-20.md` 寫成第二篇工作流文章。
- 之後如果文章數量變多，再補搜尋、分類和 RSS。
