# MSI Display Device 修復工具組

這是一套給 MSI 顯示卡內建螢幕使用的修復工具，適用於 Windows 中會出現 `MSI Display Device` 或 `USB Display` 的情況。

本專案目前包含兩條修復路徑：

- `msi-display-device-enable.ps1`
- `fix-msi-lightning-display.ps1`

## 問題現象

本工具組適用於顯示卡內建螢幕無法正常工作的情況。

常見表現如下：

- 內建螢幕黑屏
- Windows 把 `MSI Display Device` 停用
- 內建螢幕被偵測成 `USB Display`
- 監控儀表板跑到錯的螢幕，而不是顯示卡上的螢幕

## 原因判定

這些狀況不一定代表 GPU 核心本身有故障。

在受影響的系統上，問題可能出在不同層級：

- Windows 裝置 `MSI Display Device` 被停用
- `USB Display` 監視器沒有成功重新枚舉
- 監控儀表板被綁在目前的主要顯示器，而不是留在顯示卡螢幕上

## 內含檔案

- `msi-display-device-enable.ps1`
- `run-msi-display-device-enable.bat`
- `fix-msi-lightning-display.ps1`
- `run-fix-msi-lightning-display.bat`

## 解決路徑

### 1. 重新啟用 MSI Display Device

這一組用於 `MSI Display Device` 在 Windows 中被停用的情況。

腳本會：

1. 找出 `MSI Display Device`
2. 視需要重新啟用
3. 如果裝置已是 OK，但仍需修復，就執行重置

### 2. 修復內建監控畫面

這一組用於顯示卡螢幕已被辨識為 `USB Display`，但監控畫面跑到其他螢幕上的情況。

腳本會：

1. 檢查 `USB Display` 是否存在
2. 必要時重新枚舉
3. 暫時把 `USB Display` 設成主要顯示器
4. 再把原本主要顯示器切回去
5. 讓監控畫面留在顯示卡螢幕上

## 必要條件

`fix-msi-lightning-display.ps1` 需要 `MultiMonitorTool.exe`。

執行前請先把 `MultiMonitorTool.exe` 放到和腳本相同的資料夾。

## 相容性注意事項

這套工具**沒有**把單一機器的完整 USB Instance ID 寫死，但也**不能**宣稱對所有同型號顯示卡都一定通用。

目前腳本比對的模式包含：

- `MSI Display Device`
- `USB Display`
- `DISPLAY\AIC010E*`

如果其他顯示卡、韌體版本、驅動版本或地區版本使用不同的硬體識別或顯示器名稱，腳本就可能無法匹配。

## 使用方式

### 當 MSI 裝置被停用時

執行：

`run-msi-display-device-enable.bat`

### 當監控畫面跑到錯的螢幕時

先把 `MultiMonitorTool.exe` 放到同一個資料夾，再執行：

`run-fix-msi-lightning-display.bat`

## 注意事項

- 這不是 MSI 官方工具。
- 它適用於 Windows 中出現 `MSI Display Device` 與／或 `USB Display` 的 MSI 內建螢幕環境。
- 請自行承擔使用風險。
