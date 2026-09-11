# V4 Terminal Prototypes Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 补齐 SADP、QA、OM 三个独立、浅色、可点击的 V4 终端工具原型。

**Architecture:** 每个客户端是一个可直接打开的单文件 HTML，内含样式、模拟数据和交互脚本。三端复用 PO 已验证的桌面客户端信息架构，但各自维护独立主题色、状态数据与操作流程，不引入共享依赖。

**Tech Stack:** HTML5, CSS3, Vanilla JavaScript, Blob/CSV download API

**Spec:** `docs/superpowers/specs/2026-09-01-v4-terminal-prototypes-design.md`

## Global Constraints

- 三端均免登录启动，版本号显示 `v1.2.0`。
- 三端背景均不得为深色，且分别使用冷青灰、暖米白、淡紫灰工作区。
- 关键流程采用对象选择/扫描 → 参数校验 → 执行 → 结果确认。
- 所有数据为前端模拟数据，不连接真实设备、UDP、USB 或服务器。
- 不修改 `PO_Product.html`，不引入外部依赖。

---

### Task 1: SADP 设备发现与入网原型

**Files:**
- Modify: `SADP.html`

**Interfaces:**
- 页面通过 `scanDevices()`、`filterDevices()`、`openNetworkConfig()`、`saveNetworkConfig()`、`downloadLogs()` 提供可点击交互。
- 模拟设备字段包括 SN、名称、IP、MAC、系统版本、APP 版本、屏幕尺寸、在线状态、入网状态。

- [ ] 创建冷青灰浅色工作区、白色卡片、青蓝主题导航与标题栏。
- [ ] 创建扫描工具栏、设备统计、设备表格、跨网段 IP 连接入口和日志区域。
- [ ] 实现扫描状态切换、关键词过滤、跨网段 IP 校验、DHCP/静态 IP 表单校验与成功 Toast。
- [ ] 实现批量勾选、批量配置弹窗、设备名称编辑及 CSV 日志下载。
- [ ] 检查页面可直接打开，所有按钮存在对应事件函数。

### Task 2: QA 质检工作台原型

**Files:**
- Modify: `QA.html`

**Interfaces:**
- 页面通过 `runInspection()`、`retryInspection()`、`markRecheck()`、`openQaDetail()`、`downloadQaLog()` 提供可点击交互。
- 质检结果字段包括设备 SN、项目结果、老化开始/目标/运行信息、温度、最终判定和日志摘要。

- [ ] 创建暖米白浅色工作区、白色卡片、琥珀主题导航与标题栏。
- [ ] 创建设备筛选、项目选择、单台/批量选择和统计卡片。
- [ ] 实现执行前项目校验、模拟进度、部分失败、成功/失败/待复检统计。
- [ ] 实现失败项重试、复检标记、详情弹窗、老化信息展示及 CSV 日志下载。
- [ ] 检查批量任务不会重复处理已成功设备，且失败设备有原因和处理入口。

### Task 3: OM 运维升级与配置原型

**Files:**
- Modify: `OM.html`

**Interfaces:**
- 页面通过 `runUpgrade()`、`retryUpgrade()`、`validateConfig()`、`deployConfig()`、`loadConfigFile()`、`downloadOmLog()` 提供可点击交互。
- 升级支持 `.img`/`.app` 与强制/条件策略；配置字段包括服务器地址、采样频率、告警阈值。

- [ ] 创建淡紫灰浅色工作区、白色卡片、紫蓝主题导航与标题栏。
- [ ] 创建设备搜索表格并展示在线状态、固件、APP、运行时长。
- [ ] 实现升级包选择、扩展名校验、版本兼容性模拟校验、单台/批量升级、进度与失败重试。
- [ ] 实现配置表单、JSON/XML 导入、配置格式模拟校验、批量下发和结果统计。
- [ ] 实现升级/配置日志 CSV 下载和 Toast 反馈。

### Task 4: 三端验证

**Files:**
- Verify: `SADP.html`, `QA.html`, `OM.html`

- [ ] 使用 PowerShell 检查三份文件非空且包含标题、版本号、主要交互函数。
- [ ] 检查 HTML 标签闭合、脚本无明显语法错误，并确认未修改 `PO_Product.html`。
- [ ] 使用现有运行环境逐页打开并验证扫描/配置、质检执行/重试、升级/配置下发三条主流程。
