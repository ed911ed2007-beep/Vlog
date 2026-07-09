cd "D:\Edward的資料夾\OverTop\Vlog"

檢查將提交哪些檔案，不 commit、不 push：

powershell -ExecutionPolicy Bypass -File .\push-vlog.ps1 -DryRun

正式提交並推送：

powershell -ExecutionPolicy Bypass -File .\push-vlog.ps1 -Message "Add new article"
