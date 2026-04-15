# MSI Display Device 有効化ツール

Windows 上で `MSI Display Device` として認識される MSI グラフィックスカード内蔵ディスプレイ向けの簡易復旧ツールです。

このスクリプトは `MSI Display Device` が無効化されているかどうかを確認し、無効化されている場合は再度有効化を試みます。

## 症状

このツールは、グラフィックスカード上の内蔵ディスプレイが黒画面になったり機能しなくなったりし、その原因が Windows 側で対応するデバイスが無効化されているケースを想定しています。

よくある症状は次のとおりです。

- グラフィックスカード上の内蔵ディスプレイが黒画面になる
- Windows 上に `MSI Display Device` が存在する
- デバイス状態が `Disabled` になっている
- `pnputil` またはデバイス マネージャーで MSI の表示デバイスが有効になっていないことが確認できる

## 原因

この種の問題は、必ずしも GPU コアの故障を意味するわけではありません。

一部の環境では、MSI の内蔵ディスプレイに対応する USB 表示デバイスが Windows 上には残っていても、状態が Disabled になります。この状態では、デバイスを再度有効化するまで内蔵ディスプレイが黒画面のままになることがあります。

## 解決方法

このプロジェクトでは、次の復旧手順を自動化します。

1. `MSI Display Device` を検出する
2. 想定される MSI USB 表示デバイスの条件に一致するか確認する
3. デバイスが Disabled かどうかを確認する
4. Disabled の場合は `pnputil /enable-device` で再度有効化する

## 互換性に関する重要な注意

このツールは特定マシンの完全な USB Instance ID を固定していませんが、同じ型番のすべてのカードに universally compatible だと説明すべきでもありません。

現在のスクリプトは、次の条件をすべて満たすデバイスを対象にします。

- `FriendlyName = MSI Display Device`
- `Class = Display`
- `InstanceId like USB\VID_0DB0&PID_7881&MI_00*`

つまり、同じ MSI USB 表示デバイスのパターンで内蔵ディスプレイが公開されている環境向けです。

別のカード、ファームウェア版、ドライバーパッケージ、地域向けバリエーションで hardware ID、interface ID、device name が異なる場合、このスクリプトは一致しない可能性があります。

## 同梱ファイル

- `msi-display-device-enable.ps1`
- `run-msi-display-device-enable.bat`

## スクリプトの動作

- `MSI Display Device` を検索する
- 想定される表示クラスと USB デバイスパターンに一致するか確認する
- デバイスが無効化されているか確認する
- 一致したデバイスに対してのみ `pnputil /enable-device` を実行する

## 使い方

1. 2 つのファイルを同じフォルダーに置きます。
2. `run-msi-display-device-enable.bat` を実行します。

## 注意事項

- これは MSI 公式ツールではありません。
- Windows 上で `MSI Display Device` と表示される MSI 内蔵ディスプレイ環境向けです。
- 使用は自己責任で行ってください。


