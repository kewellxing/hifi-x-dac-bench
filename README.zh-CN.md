<p align="center">
  <img src="assets/app-icon.png" alt="HIFI X DAC Bench 应用图标" width="112" height="112">
</p>

<h1 align="center">HIFI X DAC Bench</h1>

<p align="center">
  <strong>给 macOS USB DAC 一份看得懂、能行动的体检结论</strong><br>
  数字传输 · 设备身份 · 切频恢复 · 稳定性 · 兼容性
</p>

<p align="center">
  <a href="https://www.hifixplayer.com/dac-bench?lang=zh"><img src="https://img.shields.io/badge/官方网站-hifixplayer.com/dac--bench-d4a259?style=for-the-badge" alt="官方网站"></a>
  <a href="https://github.com/kewellxing/hifi-x-dac-bench/releases/download/v3.6.1/HIFI-X-DAC-Bench-3.6.1-arm64.zip"><img src="https://img.shields.io/badge/下载-v3.6.1_macOS_arm64-35c48c?style=for-the-badge" alt="下载 HIFI X DAC Bench v3.6.1 macOS arm64"></a>
  <a href="https://github.com/kewellxing/hifi-x-dac-bench/releases/download/v3.6.1/HIFI-X-DAC-Bench-3.6.1-arm64.sha256"><img src="https://img.shields.io/badge/SHA--256-校验-d4a259?style=for-the-badge" alt="校验 SHA-256"></a>
  <img src="https://img.shields.io/badge/macOS-14.0%2B_(Apple_Silicon)-1f2428?style=for-the-badge&logo=apple&logoColor=white" alt="macOS 14+ Apple Silicon">
  <a href="https://www.hifixplayer.com/buy.html?product=dac-bench&lang=zh"><img src="https://img.shields.io/badge/Pro_买断-US%246.99_%2F_%C2%A549-e5b567?style=for-the-badge" alt="升级 Pro 买断"></a>
</p>

<p align="center">
  <a href="README.md">English</a> · <strong>简体中文</strong> · <a href="CHANGELOG.md">更新记录</a> · <a href="docs/FREE-VS-PRO.md">免费版与 Pro</a>
</p>

---

<p align="center">
  <img src="assets/screenshots/01-result-overview-zh.png" alt="HIFI X DAC Bench 在 macOS 上的数字传输检测结果" width="100%">
</p>

> **关于本仓库：** HIFI X DAC Bench 是闭源商业 macOS 软件。这里仅发布经过验证的
> GitHub Release、校验值、用户文档、产品截图和社区问题反馈入口。应用源码与
> Pro 分发包不在本仓库公开。

## 它回答什么问题

HIFI X DAC Bench 检查 Mac 到 USB DAC 之间的数字链路，并直接告诉用户：

- 它适合什么场景
- 当前主要限制是什么
- 哪些情况需要谨慎
- 这次结论有多可信

它主要解决这些实际问题：

- 这台 DAC 在 macOS 下能否干净地切换采样率
- 切频后是否会长时间静音，恢复发生在哪个阶段
- macOS 能否取得独占访问，并在释放后安全恢复设备
- 高码率和主机负载下，USB 数字链路是否持续稳定
- 当前设备是被精确识别，还是只匹配到相似型号
- 评测或长时间播放前，哪些警告需要先处理

应用里的专业词和测量指标都有就地说明，不只给数值。中文与 English
分别编写，不依赖实时机器翻译。

## 当前免费版与 Pro 原地解锁

当前公开发布版本为 **HIFI X DAC Bench 3.6.1**（开箱即用免费版，内置 100% 离线 Ed25519 许可证激活窗口；前往 [hifixplayer.com/dac-bench](https://www.hifixplayer.com/dac-bench?lang=zh) 可一次性买断 Pro：**US$6.99 / ¥49**，无需重装）。

| 能力 | 免费版 |
| --- | :---: |
| USB DAC 扫描、厂商与产品名称、VID:PID、固件、序列号读取 | 支持 |
| 固定 5 秒快速体检 | 支持 |
| 七维数字链路等级与核心 KPI | 支持 |
| 直白结论、优点、限制与置信度 | 支持 |
| 专业指标说明与测量边界 | 支持 |
| 两款固定基准对比 | 支持 |
| USB 拓扑基础检查 | 支持 |
| 带 `FREE EDITION` 标记的基础 PNG 报告 | 支持 |
| 所有严重警告与安全异常 | 保留 |
| 完整中文与 English 双语体验 | 支持 |

完整版本边界见 [免费版与 Pro](docs/FREE-VS-PRO.md)。

## 如何理解测试结果

首屏等级描述的是：**在当前 Mac、USB 端口、线材和连接拓扑下，macOS 到
DAC 的数字路径表现**。它不是整台 DAC 的模拟声音评分。

在没有外接高性能 ADC 或实验室设备时，HIFI X DAC Bench 不会声称测出
SINAD、THD+N、模拟频响、输出阻抗、耳放推力、底噪或真实听感。相关项目会
明确显示为 **未测**，不会用推测值代替实测。

> 数字链路等级不等于模拟音质结论。

## 下载与安装

**直接下载：** [HIFI X DAC Bench 3.6.1（macOS arm64）](https://github.com/kewellxing/hifi-x-dac-bench/releases/download/v3.6.1/HIFI-X-DAC-Bench-3.6.1-arm64.zip)

### 系统要求

- macOS 14.0 或更高版本
- Apple Silicon Mac（`arm64`）
- 进行硬件测试时需要一个标准 USB Audio Class 设备

### 安装

1. 直接下载 [macOS arm64 ZIP](https://github.com/kewellxing/hifi-x-dac-bench/releases/download/v3.6.1/HIFI-X-DAC-Bench-3.6.1-arm64.zip)。
   不要下载 GitHub 自动生成的 **Source code** 源码压缩包。
2. 打开前核对发布页提供的 SHA-256 校验值。
3. 将 `HIFI X DAC Bench.app` 移入 `Applications`。
4. 当前构建使用 ad-hoc 签名。如果 Gatekeeper 拦截，请在
   **系统设置 → 隐私与安全性** 中选择 **仍要打开**。
5. 可选：点击顶部栏 **激活 Pro**，粘贴在 [hifixplayer.com/dac-bench](https://www.hifixplayer.com/dac-bench?lang=zh) 购买的离线许可证即可原地解锁 Pro 全部能力。

当前预览版尚未通过 Apple 公证。不要全局关闭 Gatekeeper，只应运行来自
官方 GitHub Release 或 [hifixplayer.com](https://www.hifixplayer.com/) 的构建。

## 截图与隐私

公开截图都经过复核，USB 序列号和其他设备身份信息在发布前会被遮盖。
未经脱敏的原始截图不会提交到本仓库。

可重复执行的 OCR 脱敏流程见 [docs/SCREENSHOTS.md](docs/SCREENSHOTS.md)。

![HIFI X DAC Bench 免费预览版](assets/social-preview.png)

## 反馈与支持

- **问题报告：** [提交 Bug](https://github.com/kewellxing/hifi-x-dac-bench/issues/new?template=bug-report.yml)
- **DAC 兼容性结果：** [提交测试结果](https://github.com/kewellxing/hifi-x-dac-bench/issues/new?template=dac-compatibility.yml)
- **功能建议：** [提出建议](https://github.com/kewellxing/hifi-x-dac-bench/issues/new?template=feature-request.yml)
- **安全或隐私问题：** 请遵循 [SECURITY.md](SECURITY.md)
- **官方网站：** [hifixplayer.com](https://www.hifixplayer.com/)

请不要在 GitHub 公开 Issue 中粘贴许可证密钥、订单信息、真实设备序列号
或未脱敏的诊断截图。

## 隐私

HIFI X DAC Bench 是本地诊断工具。免费版不要求账号，不包含广告 SDK、遥测
或云端上传流程。完整范围见 [PRIVACY.md](PRIVACY.md)。

---

<p align="center">
  <sub>© 2026 HIFI X Player。保留所有权利。数字链路结果与模拟音频结论
  始终分开呈现。</sub>
</p>

