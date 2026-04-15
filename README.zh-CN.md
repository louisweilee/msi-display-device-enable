# MSI Display Device 启用工具

这是一个用于 MSI 显卡内建屏幕设备的简易恢复工具，适用于在 Windows 中显示为 `MSI Display Device` 的情况。

此脚本会检查 `MSI Display Device` 是否处于禁用状态；如果是，就尝试重新启用它。

## 问题现象

本工具适用于显卡上的内建屏幕黑屏，或完全失去作用，且对应 Windows 设备被禁用的情况。

常见表现如下：

- 显卡上的内建屏幕变成黑屏
- Windows 中可以看到 `MSI Display Device`
- 设备状态显示为 `Disabled`
- `pnputil` 或设备管理器显示该 MSI 显示设备未启用

## 原因判定

在这类情况下，问题不一定是 GPU 核心故障。

有些系统会把 MSI 内建屏幕对应的 USB 显示设备保留在 Windows 中，但设备状态变成禁用。只要该设备没有重新启用，内建屏幕就可能持续黑屏。

## 解决方案

本项目提供的处理方式如下：

1. 找到 `MSI Display Device`
2. 验证它是否符合预期的 MSI USB 显示设备条件
3. 检查当前是否为禁用状态
4. 如果已禁用，就使用 `pnputil /enable-device` 重新启用
## 兼容性说明

本工具**没有**把单一机器的完整 USB Instance ID 写死，但也**不能**宣称对所有同型号显卡都一定通用。

目前脚本使用以下条件进行匹配：

- `FriendlyName = MSI Display Device`
- `Class = Display`
- `InstanceId like USB\VID_0DB0&PID_7881&MI_00*`

也就是说，它适用于那些把内建 MSI 屏幕暴露为相同 MSI USB 显示设备模式的系统。

如果其他显卡、固件版本、驱动版本或地区版本使用不同的硬件 ID、接口 ID 或设备名称，这个脚本就可能无法匹配。

## 包含文件

- `msi-display-device-enable.ps1`
- `run-msi-display-device-enable.bat`

## 脚本会做什么

- 查找 `MSI Display Device`
- 确认设备类别与 USB 设备模式符合预期
- 检查设备是否已禁用
- 只对匹配到的设备执行 `pnputil /enable-device`

## 使用方法

1. 将两个文件放在同一个文件夹中。
2. 运行 `run-msi-display-device-enable.bat`。

## 注意事项

- 这不是 MSI 官方工具。
- 它只适用于在 Windows 中显示为 `MSI Display Device` 的 MSI 内建屏幕设备。
- 使用风险请自行承担。

