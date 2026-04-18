# MSI Display Device 修復ツールキット

これは、Windows 上で `MSI Display Device` または `USB Display` として認識される MSI グラフィックスカード内蔵画面向けの修復ツールキットです。

現在このプロジェクトには、2 つの修復ルートがあります。

- `msi-display-device-enable.ps1`
- `fix-msi-lightning-display.ps1`

## 症状

このツールキットは、グラフィックスカードの内蔵画面が正常に動作しないケースを対象としています。

よくある症状は次のとおりです。

- 内蔵画面が黒画面のままになる
- Windows が `MSI Display Device` を無効化する
- 内蔵画面が `USB Display` として認識される
- モニタリングダッシュボードがグラフィックスカードの画面ではなく別のモニターに表示される

## 原因

これらの症状は、必ずしも GPU コア自体の故障を意味するわけではありません。

影響を受ける環境では、問題が複数の層で発生することがあります。

- Windows デバイス `MSI Display Device` が無効化される
- `USB Display` モニターが正しく再列挙されない
- モニタリングダッシュボードがグラフィックスカード画面ではなく現在のメインモニターに紐付く

## 同梱ファイル

- `msi-display-device-enable.ps1`
- `run-msi-display-device-enable.bat`
- `fix-msi-lightning-display.ps1`
- `run-fix-msi-lightning-display.bat`

## 解決ルート

### 1. MSI Display Device を再度有効化する

`MSI Display Device` が Windows で無効化されている場合はこちらを使います。

このスクリプトは次の処理を行います。

1. `MSI Display Device` を検出する
2. 必要に応じて再度有効化する
3. デバイスがすでに OK 状態でも回復が必要な場合はリセットする

### 2. 内蔵モニタリング画面を復旧する

グラフィックスカードの画面が `USB Display` として認識されているのに、モニタリングダッシュボードが別のモニターに表示される場合はこちらを使います。

このスクリプトは次の処理を行います。

1. `USB Display` が存在するか確認する
2. 必要なら再列挙する
3. 一時的に `USB Display` をメインモニターにする
4. 元のメインモニターに戻す
5. モニタリングダッシュボードをグラフィックスカード画面に残す

## 必要条件

`fix-msi-lightning-display.ps1` には `MultiMonitorTool.exe` が必要です。

実行前に `MultiMonitorTool.exe` をスクリプトと同じフォルダーに置いてください。

## 互換性に関する重要な注意

このツールキットは特定マシンの完全な USB Instance ID を固定していませんが、同じ型番のすべてのカードに対して universally compatible だと説明すべきでもありません。

現在の一致条件には次のようなパターンが含まれます。

- `MSI Display Device`
- `USB Display`
- `DISPLAY\AIC010E*`

別のカード、ファームウェア版、ドライバーパッケージ、地域向けモデルが異なるハードウェア識別子やモニター名を使っている場合、スクリプトが一致しない可能性があります。

## 使い方

### MSI Display Device が無効化されている場合

次を実行します。

`run-msi-display-device-enable.bat`

### モニタリングダッシュボードが別のモニターに出る場合

`MultiMonitorTool.exe` を同じフォルダーに置いてから、次を実行します。

`run-fix-msi-lightning-display.bat`

## 注意事項

- これは MSI 公式ツールではありません。
- Windows 上で MSI 内蔵画面が `MSI Display Device` および／または `USB Display` として認識される環境向けです。
- 使用は自己責任で行ってください。
