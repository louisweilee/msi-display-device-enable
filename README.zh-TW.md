# MSI Display Device 啟用工具

這是一個用於 MSI 顯示卡內建螢幕裝置的簡易復原工具，適用於 Windows 中顯示為 `MSI Display Device` 的情況。

此腳本會檢查 `MSI Display Device` 是否處於停用狀態；如果是，就嘗試重新啟用它。

## 問題現象

本工具適用於顯示卡上的內建螢幕黑屏，或完全失去作用，且對應 Windows 裝置被停用的情況。

常見表現如下：

- 顯示卡上的內建螢幕變成黑屏
- Windows 裡可看到 `MSI Display Device`
- 裝置狀態顯示為 `Disabled`
- `pnputil` 或裝置管理員顯示該 MSI 顯示裝置未啟用

## 原因判定

在這類情況下，問題不一定是 GPU 核心故障。

有些系統會把 MSI 內建螢幕對應的 USB 顯示裝置保留在 Windows 中，但裝置狀態變成停用。只要該裝置未重新啟用，內建螢幕就可能持續黑屏。

## 解決方案

本專案提供的處理方式如下：

1. 找出 `MSI Display Device`
2. 驗證它是否符合預期的 MSI USB 顯示裝置條件
3. 檢查目前是否為停用狀態
4. 若已停用，就使用 `pnputil /enable-device` 重新啟用
## 相容性注意事項

本工具**沒有**把單一機器的完整 USB Instance ID 寫死，但也**不能**宣稱對所有同型號顯示卡都一定通用。

目前腳本使用以下條件進行比對：

- `FriendlyName = MSI Display Device`
- `Class = Display`
- `InstanceId like USB\VID_0DB0&PID_7881&MI_00*`

也就是說，它適用於那些把內建 MSI 螢幕暴露成相同 MSI USB 顯示裝置模式的系統。

如果其他顯示卡、韌體版本、驅動版本或地區版本使用不同的硬體 ID、介面 ID 或裝置名稱，這支腳本就可能無法匹配。

## 內含檔案

- `msi-display-device-enable.ps1`
- `run-msi-display-device-enable.bat`

## 腳本會做的事

- 尋找 `MSI Display Device`
- 確認裝置類別與 USB 裝置模式符合預期
- 檢查裝置是否已停用
- 只對匹配到的裝置執行 `pnputil /enable-device`

## 使用方式

1. 將兩個檔案放在同一個資料夾。
2. 執行 `run-msi-display-device-enable.bat`。

## 注意事項

- 這不是 MSI 官方工具。
- 它只適用於 Windows 中顯示為 `MSI Display Device` 的 MSI 內建螢幕裝置。
- 請自行承擔使用風險。

