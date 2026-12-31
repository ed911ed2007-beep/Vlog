# NemesIIS 資安事件：Windows Server／IIS 緊急修補與入侵檢查 SOP

- 版本：v1.0｜2026-12-31
- 分類：IT 工作筆記／SECURITY
- 適用：維運 Windows Server、IIS、傳統 ASP.NET (.NET Framework) 的資訊人員
- 公開版範例；不代表任何特定企業受影響或已完成修補。執行前須取得變更授權。

## 1. 事件確認與修補基準

Microsoft 已確認 CVE-2026-142748 與 CVE-2026-105519 均遭利用。12/15 的威脅情報更新指出，前者已出現可自行擴散的蠕蟲。兩項更新各自獨立；不得只安裝 Windows 累積更新就結案。

| 漏洞 | 受影響元件 | 原始修補基準 |
|---|---|---|
| CVE-2026-142748（NemesIIS） | .NET Framework 3.5／4.x 的 ASP.NET 動態編譯 | 2026-12-08 .NET Framework 安全更新 |
| CVE-2026-105519 | IIS；依組態可能發生授權繞過、資料暴露或遠端程式碼執行 | 2026-12-10 Windows OOB 累積安全更新 |

原廠 12/10 Windows OOB 更新包含 12/8 Windows 月例更新，但不包含獨立的 .NET Framework 修補。若已有較新更新，按個別 CVE、OS build、Framework 版本與原廠取代關係確認涵蓋，不要求重複安裝舊套件。兩項適用更新裝完可一次完整重啟；僅重啟 IIS 或 App Pool 不足。WAF 或網路限制只能暫時減少曝露。

## 2. P0／P1／P2 優先順序與責任

| 波次 | 建議時限（內部目標） | 對象 | 完成證據 |
|---|---|---|---|
| P0 | 0–4 小時盤點，當日緊急修補 | 公網 IIS、敏感或關鍵 Web 應用 | 曝露、適用 KB、重啟、調查 |
| P1 | 24 小時內 | 其他正式 BPM、ERP、HR、內部 Web | 修補及功能驗收 |
| P2 | 48 小時內 | 其餘受影響 DEV、UAT、備援、舊 VM | 清冊及修補或隔離證據 |

時限為建議，不是原廠 SLA；依曝露、事件跡象及業務衝擊調整。已疑似入侵的主機直接進入事件應變，不按一般維護排隊。服務負責人確認停機窗口，MIS 執行，資安人員覆核調查與結案。

## 3. 唯讀盤點（本機管理員 PowerShell）

在已授權的 Windows Server 2016／2019 等主機執行。以下範例不變更系統；ServerManager、WebAdministration 模組及事件記錄須存在。不要將包含內網資訊的輸出發到公網。

```powershell
Get-CimInstance Win32_OperatingSystem |
    Select-Object Caption, Version, BuildNumber, LastBootUpTime

Get-WindowsFeature Web-Server, Web-Asp-Net, Web-Asp-Net45, NET-Framework-Core, NET-Framework-45-Core |
    Select-Object Name, InstallState

Get-Service -Name W3SVC,WAS -ErrorAction SilentlyContinue

Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full' -ErrorAction SilentlyContinue |
    Select-Object Release, Version

if (Get-Module -ListAvailable WebAdministration) {
    Import-Module WebAdministration
    Get-Website | Select-Object Name, State, ApplicationPool
    Get-WebApplication | Select-Object Path, ApplicationPool
    Get-WebBinding | Select-Object protocol, bindingInformation
}
```

角色未安裝不等於確認不適用；核對應用程式、Framework、IIS Express／開發工具及原廠產品公告。公網曝露需比對防火牆、NAT、反向代理、負載平衡與既有資產清冊，不可只看本機 IIS binding。對委外或雲端託管服務，另取得供應商修補證明。

盤點欄位：資產代號、OS/build、Framework、IIS、服務類型、曝露、CVE 適用狀態、負責人、預定窗口。未知一律標記「待確認」，不能視為安全。

## 4. 變更前：備份、隔離及回復準備

- 有疑似攻擊跡象：先通知事件應變、依核准程序隔離主機並保留證據；勿先刪檔、清除記錄或回復舊快照。
- 確認應用及資料庫備份一致性、可復原性、復原時間與備份保護。VM snapshot 只是輔助，不是獨立備份。
- 依 MSRC 對照兩項 CVE 適用的 KB 與已取代套件，從核准更新通道取得修補。停止支援的 OS 需確認 ESU／供應商支援；無修補途徑則隔離或遷移。
- 驗證測試環境相容性；HA 逐節點排空流量；正式維護窗口與回復條件需核准。

## 5. 修補與重啟

1. 安裝適用的 Windows OOB 修補或確認後續累積更新已涵蓋 CVE-2026-105519。
2. 獨立安裝／確認 .NET Framework 更新已涵蓋 CVE-2026-142748。
3. 按變更核准窗口完整重啟主機，確認正常開機。不要以 iisreset 替代。
4. 以更新管理平台、Security Update Guide、Windows 套件狀態交叉核對兩項修補。Hotpatch 依原廠套件說明處理。

```powershell
Get-HotFix | Sort-Object InstalledOn -Descending |
    Select-Object -First 30 HotFixID, Description, InstalledOn

Get-WindowsPackage -Online |
    Where-Object PackageState -eq 'Installed' |
    Select-Object PackageName, InstallTime

Get-CimInstance Win32_OperatingSystem |
    Select-Object Version, BuildNumber, LastBootUpTime

Get-Service -Name W3SVC,WAS -ErrorAction SilentlyContinue
```

Get-HotFix 可能不列出全部 .NET 更新；不可單憑列表缺項或 OS build 判斷漏洞是否已修。需記錄實際 KB、安裝狀態、適用版本、重啟時間與管理平台證據。

## 6. 入侵調查：Patch 不等於未遭入侵

保留 IIS／WAF、EDR、DNS／Proxy、Windows Event Log 等記錄，涵蓋可取得的曝露期間（建議至少回查自 12/8 至修補日，並依保存期限向前延伸）。先從原廠 12/15 更新的完整 IOC 與 Hunting 查詢比對。

高價值線索：異常 IIS worker 子程序、陌生 Web Shell、新增排程、可疑動態組件、異常對外連線。正常 ASP.NET 也可能產生 vbc.exe 或 App_Web_*.dll，不能只憑名稱判定。

已公布的部分 IOC（僅檢查現有記錄，不連線）：
- 排程名稱：WinDefUpd、WinDefUpdBoot
- 網路指標：x.trustx[.]cc；HTTP User-Agent：autohunt/1.0
- 檔名線索：iis.exe、iisadmin.exe.exe（核對官方 hash、路徑、簽章與程序關聯）

```powershell
Get-ScheduledTask | Where-Object {
    $_.TaskName -in 'WinDefUpd','WinDefUpdBoot'
} | Select-Object TaskPath, TaskName, State

Get-CimInstance Win32_Process | Where-Object {
    $_.Name -in 'w3wp.exe','vbc.exe','iis.exe','iisadmin.exe.exe'
} | Select-Object Name, ProcessId, ParentProcessId, ExecutablePath

# 需要事先啟用對應稽核且記錄仍存在
$since = (Get-Date).AddDays(-30)
Get-WinEvent -FilterHashtable @{
    LogName='Security'; Id=4688; StartTime=$since
} -MaxEvents 5000 -ErrorAction Continue |
    Where-Object { $_.Message -match 'w3wp\.exe|WinDefUpd|iisadmin\.exe\.exe' } |
    Select-Object TimeCreated, Id, RecordId
```

上面只供快速抽查，受稽核、事件上限及記錄覆寫影響；沒有結果不等於未曾被利用。應由 EDR／SIEM 做完整期間關聯分析，確認事件來源、程序父子關係及 Web 檔案完整性。未取得必要記錄必須標示「可視性不足」。

若懷疑已入侵：隔離、保全證據、確認攻擊範圍與橫向移動、評估乾淨重建。對 classic ASP.NET 評估可能外洩的 machineKey、應用憑證、資料庫及服務帳號；由事件應變與應用負責人依官方程序輪替，檢查 Session／ViewState 相容性。不能只改金鑰就結案。

## 7. 業務功能驗收與回復

| 系統 | 最低 Smoke Test |
|---|---|
| BPM | 登入／AD、表單、測試簽核、附件、通知、API、SQL |
| ERP／HR | 登入、授權、測試報表、整合、排程 |
| 官網／Portal | HTTPS、公開及受保護路徑、登入、後端 API、錯誤記錄 |

使用測試帳號與測試資料；勿觸發正式付款或簽核。另驗證未授權帳號仍被拒絕、EDR 正常、服務與備份工作正常。若失敗：先停止擴大部署，按核准的回復方案處置；不得把已知易受攻擊的版本重新暴露於網路。疑似入侵時優先採乾淨復原而非直接回滾。

## 8. 結案表與證據鏈

| 欄位 | 記錄（示例空白） |
|---|---|
| 變更／事件單號、資產代號 | 待填 |
| OS build／Framework／曝露 | 待填 |
| 142748 適用 KB／證據 | 待填 |
| 105519 適用 KB／證據 | 待填 |
| 重啟時間／變更結果 | 待填 |
| IOC 查核期間／來源／結果 | 待填 |
| 功能與授權驗收 | 待填 |
| 殘餘風險／例外／負責人 | 待填 |
| 執行／資安覆核／業務驗收 | 待填 |

- [ ] 所有受影響資產已盤點，未知與例外具負責人及時限。
- [ ] 兩項適用更新都已驗證，完成完整重啟。
- [ ] 功能及權限回歸測試通過。
- [ ] 已檢視 IOC 與可用記錄；可疑主機另立事件單。
- [ ] 保存變更前後版本、更新與測試紀錄，必要時將證據檔雜湊存入受控紀錄。
- [ ] 資安與系統負責人覆核；未完成者不得標記全數結案。

## 9. 管理結論

用 PDCA 管理：Plan 資產與風險排序 → Do 核准修補 → Check 技術、業務及入侵證據 → Act 追蹤例外與改善緊急修補 SLA。48／72 小時只是建議管理節點；若有持續攻擊或可視性不足，延續調查。

本 SOP 是公開一般化作業指引，非任何實際環境的修補結果；未在特定 Windows Server 實機執行測試。實際 KB、版本、更新取代關係與 IOC 以最新官方公告為準。

## 10. 參考來源（2026-12-31 查閱）

- [Microsoft Security Blog（12/11 發布，12/15 更新）](https://www.microsoft.com/en-us/security/blog/2026/12/11/critical-asp-net-iis-vulnerabilities-exploitation-mitigation-microsoft-defender-guidance/)
- [MSRC（12/10）：IIS OOB 更新及處置說明](https://www.microsoft.com/en-us/msrc/blog/2026/12/customer-guidance-for-the-out-of-band-iis-security-update-cve-2026-105519)
- [Microsoft Security Update Guide：CVE-2026-142748](https://msrc.microsoft.com/update-guide/vulnerability/CVE-2026-142748)
- [Microsoft Security Update Guide：CVE-2026-105519](https://msrc.microsoft.com/update-guide/vulnerability/CVE-2026-105519)
- [iThome 事件報導](https://www.ithome.com.tw/news/181175)
