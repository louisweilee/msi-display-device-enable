# MSI Display Device 修复工具组

这是一套给 MSI 显卡内建屏幕使用的修复工具，适用于在 Windows 中会出现 `MSI Display Device` 或 `USB Display` 的情况。

本项目目前包含两条修复路径：

- `msi-display-device-enable.ps1`
- `fix-msi-lightning-display.ps1`

## 问题现象

本工具组适用于显卡内建屏幕无法正常工作的情况。

常见表现如下：

- 内建屏幕黑屏
- Windows 把 `MSI Display Device` 禁用
- 内建屏幕被识别成 `USB Display`
- 监控仪表板跑到错误的屏幕，而不是显卡上的屏幕

## 原因判定

这些情况不一定代表 GPU 核心本身有故障。

在受影响的系统上，问题可能出在不同层级：

- Windows 设备 `MSI Display Device` 被禁用
- `USB Display` 显示器没有成功重新枚举
- 监控仪表板被绑定在当前的主显示器，而不是留在显卡屏幕上

## 包含文件

- `msi-display-device-enable.ps1`
- `run-msi-display-device-enable.bat`
- `fix-msi-lightning-display.ps1`
- `run-fix-msi-lightning-display.bat`

## 解决路径

### 1. 重新启用 MSI Display Device

这一组用于 `MSI Display Device` 在 Windows 中被禁用的情况。

脚本会：

1. 找到 `MSI Display Device`
2. 视情况重新启用
3. 如果设备已是 OK，但仍需修复，就执行重置

### 2. 修复内建监控画面

这一组用于显卡屏幕已经被识别为 `USB Display`，但监控画面跑到其他屏幕上的情况。

脚本会：

1. 检查 `USB Display` 是否存在
2. 必要时重新枚举
3. 临时把 `USB Display` 设成主显示器
4. 再把原来的主显示器切回去
5. 让监控画面留在显卡屏幕上

## 前置条件

`fix-msi-lightning-display.ps1` 需要 `MultiMonitorTool.exe`。

运行前请先把 `MultiMonitorTool.exe` 放到和脚本相同的文件夹。

## 兼容性说明

这套工具**没有**把单一机器的完整 USB Instance ID 写死，但也**不能**宣称对所有同型号显卡都一定通用。

目前脚本匹配的模式包括：

- `MSI Display Device`
- `USB Display`
- `DISPLAY\AIC010E*`

如果其他显卡、固件版本、驱动版本或地区版本使用不同的硬件标识或显示器名称，脚本就可能无法匹配。

## 使用方法

### 当 MSI 设备被禁用时

运行：

`run-msi-display-device-enable.bat`

### 当监控画面跑到错误的屏幕时

先把 `MultiMonitorTool.exe` 放到同一个文件夹，再运行：

`run-fix-msi-lightning-display.bat`

## 注意事项

- 这不是 MSI 官方工具。
- 它适用于在 Windows 中出现 `MSI Display Device` 和／或 `USB Display` 的 MSI 内建屏幕环境。
- 使用风险请自行承担。
