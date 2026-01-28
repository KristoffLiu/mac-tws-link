# macOS-TWS-Link

macOS-TWS-Link 是一个开源的 macOS 插件，旨在为连接到 Mac 的第三方 TWS 耳机（如 Sony, Bose, Jabra 等）提供类似 iOS 的精美电量弹窗体验。

## ✨ 特性

- **实时监听**：自动检测 TWS 耳机连接状态。
- **精美 UI**：基于 SwiftUI 构建的动态模糊背景弹窗。
- **电量显示**：实时展示耳机剩余电量。
- **原生体验**：完美的系统层级融合与动画效果。

## 🚀 开发计划

项目目前处于开发初期，分为以下四个阶段：

### 阶段 1：基础架构与权限
- [x] 创建项目基础结构
- [ ] 配置蓝牙权限
- [ ] 实现菜单栏图标

### 阶段 2：蓝牙监听逻辑
- [ ] 引入 IOBluetooth 框架
- [ ] 设备连接状态实时监听
- [ ] 过滤音频类蓝牙设备

### 阶段 3：UI 弹窗开发
- [ ] 实现 SwiftUI 弹窗视图
- [ ] 悬浮置顶窗口管理
- [ ] 动画与自动消失逻辑

### 阶段 4：电量获取与优化
- [ ] 读取 BatteryPercent
- [ ] 增加开机自启动
- [ ] 性能与细节美化

## 🛠 开发环境

- **Xcode**: 15.0+
- **macOS**: 14.0+ (Sonoma)
- **Language**: Swift / SwiftUI
- **Frameworks**: IOBluetooth, IOKit, SwiftUI

## 🤝 贡献

欢迎提交 Issue 或 Pull Request 来完善这个项目！

---

*Powered by Antigravity AI*
