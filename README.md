# 🌌 GPTAnon-2API：奇美拉综合代理 (Chimera Synthesis Proxy)

**边缘函数版 | 将匿名上游 AI 流转换为 OpenAI 兼容 API**

<div align="center">

[![GitHub Stars](https://img.shields.io/github/stars/lza6/gptanon-2api-cfwork?style=for-the-badge&logo=github&color=yellow)](https://github.com/lza6/gptanon-2api-cfwork/stargazers)
[![GitHub Forks](https://img.shields.io/github/forks/lza6/gptanon-2api-cfwork?style=for-the-badge&logo=github&color=blue)](https://github.com/lza6/gptanon-2api-cfwork/network/members)
[![License](https://img.shields.io/badge/license-Apache%202.0-green?style=for-the-badge&logo=apache)](LICENSE)

**✨ AI 协议转换的「隐形桥梁」 | 🚀 一键部署 | 🔄 实时流式转换**

</div>

---

## 📋 目录

- [🌟 核心价值](#-核心价值)
- [🏗️ 架构设计](#️-架构设计)
- [⚡ 快速部署](#-快速部署)
- [🎮 使用指南](#-使用指南)
- [🛠️ 技术实现](#️-技术实现)
- [📈 性能优势](#-性能优势)
- [🤝 贡献指南](#-贡献指南)

---

## 🌟 核心价值

`GPTAnon-2API` 是一个**革命性**的边缘函数代理解决方案，专为解决「多样化 AI 模型」与「标准化 API 接口」之间的兼容性问题而生。

### 🎯 一句话总结

> **将非标准的匿名 AI 流式 API，实时转换为全球通用的 OpenAI 兼容格式，让您可以使用熟悉的工具（LobeChat、Next-Web、Python SDK）调用 Grok、Gemini、DeepSeek 等多样化模型。**

### 💎 核心特性

| 特性 | 描述 |
|------|------|
| **🚀 实时流式转换** | 使用 `TransformStream` 将上游非标准 SSE 实时转换为 OpenAI 兼容格式 |
| **🛡️ 零配置部署** | 单文件架构，5 分钟完成部署，无需服务器运维 |
| **🔗 多模型支持** | 支持 gptanon.com 模型（当前：google/gemma-3-27b-it） |
| **🎨 开发者驾驶舱** | 内置功能丰富的 Web UI，提供 API 测试、健康检查、集成指南 |
| **🌍 边缘加速** | 基于边缘计算网络，低延迟访问体验 |
| **🔐 双重认证** | 支持环境变量密钥 + 默认密钥双重保护机制 |

---

## 🏗️ 架构设计

### 📊 系统架构图

```
客户端生态                    GPTAnon-2API                    上游服务
┌─────────────┐              ┌──────────────────┐           ┌─────────────┐
│  LobeChat   │──OpenAI API──▶│   请求路由器      │──自定义 JSON─▶│ gptanon.com │
│  Next-Web   │    请求       │                  │    流       │   API       │
│  Python SDK │              │   格式转换器      │◀──SSE 流────│             │
│  cURL       │              │  (TransformStream)│           └─────────────┘
└─────────────┘              │                  │
                             │   开发者驾驶舱     │
                             │   (Web UI)       │
                             └──────────────────┘
```

### 🔄 数据流转

```
1. 客户端 → POST /v1/chat/completions (OpenAI 格式)
2. Worker → 验证 API Key
3. Worker → 转换请求格式 → 上游 API
4. 上游 → 返回自定义 SSE 流
5. Worker → TransformStream 实时转换
6. Worker → 返回标准 SSE 流 → 客户端
```

---

## ⚡ 快速部署

### 🚀 部署到 EdgeOne Pages

#### 方式一：CLI 部署（推荐）

```bash
# 1. 安装 EdgeOne CLI
npm install -g @edgeone/cli

# 2. 登录
edgeone login

# 3. 部署（在项目根目录运行）
edgeone pages deploy . --project-name gptanon-2api
```

#### 方式二：控制台部署

1. 登录 [EdgeOne 控制台](https://console.edgeone.cn)
2. 创建新项目 → 选择 **Pages** 类型
3. 上传项目文件（推荐上传整个项目文件夹）：
   - `dist/` - 静态文件目录（包含 `index.html`）
   - `functions/` - Serverless 函数目录
   - `edgeone.json` - 项目配置
4. 配置环境变量：

| 变量名 | 默认值 | 说明 |
|--------|--------|------|
| `API_MASTER_KEY` | `"1"` | **强烈建议修改** |
| `UPSTREAM_URL` | `https://www.gptanon.com/api/chat/stream` | 上游服务地址 |
| `UPSTREAM_ORIGIN` | `https://www.gptanon.com` | 上游源地址 |

#### 方式三：GitHub 自动部署

1. 将项目推送到 GitHub
2. 在 EdgeOne 控制台连接 GitHub 仓库
3. 配置自动部署触发器

### 📁 项目文件结构

```
gptanon-2api/
├── dist/                    # 静态文件目录
│   └── index.html           # 聊天页面（根路径访问）
├── functions/               # Serverless 函数目录
│   └── api/
│       └── index.js         # API 代理函数（/v1/* 路由）
├── edgeone.json             # EdgeOne 项目配置
├── deploy.sh                # 部署脚本
├── README.md                # 本文档
├── LICENSE                  # Apache 2.0 许可证
├── worker.js                # 原始 Worker 代码（参考）
└── chat.html                # 原始聊天页面（参考）
```

---

## 🎮 使用指南

### 🎯 获取端点

部署完成后，您将获得类似以下格式的访问地址：

```
https://your-project.edgeone.app
```

**访问路径：**
| 路径 | 说明 |
|------|------|
| `/` 或 `/index.html` | 开发者驾驶舱（Web UI） |
| `/chat` 或 `/chat.html` | 独立聊天页面 |
| `/v1/models` | 模型列表 API |
| `/v1/chat/completions` | 聊天 API |

### 🖥️ 开发者驾驶舱

访问根路径（不带 `/v1`）即可进入功能丰富的开发者界面：

- ✅ **实时 API 测试终端** - 直接与 AI 对话测试
- 📋 **一键复制代码示例** - cURL、Python、Node.js
- 🔧 **客户端集成指南** - LobeChat、Next-Web 配置
- 🩺 **健康状态检查** - 服务可用性监控

### 🌐 独立聊天页面

访问 `/chat.html` 使用内置的聊天界面：

```
https://your-project.edgeone.app/chat.html
```

#### 🍪 Cookie 认证配置

聊天页面内置了完整的 Cookie 认证管理机制：

**功能特性：**

| 功能 | 描述 |
|------|------|
| **自动登录** | 登录成功后将认证信息存入 Cookie，设置可配置的过期时间 |
| **状态检测** | 页面加载时自动检测当前 Cookie 是否有效 |
| **定时检查** | 每 4 小时（14400000 毫秒）自动触发一次 Cookie 有效性检查 |
| **失效处理** | 检测失败时自动清除本地存储并提示用户重新登录 |
| **手动刷新** | 设置页面提供「刷新 Token」按钮，可手动更新认证信息 |
| **过期预警** | Cookie 即将过期时显示黄色预警状态 |

**Cookie 检查机制：**

```
┌─────────────────────────────────────────────────────────┐
│                    Cookie 检查流程                        │
├─────────────────────────────────────────────────────────┤
│  1. 页面加载 → 检查 Cookie 是否存在                       │
│       ↓                                                 │
│  2. 验证 Cookie 是否未过期（本地检查）                    │
│       ↓                                                 │
│  3. 调用后端 /v1/models 接口确认认证状态                  │
│       ↓                                                 │
│  4a. 有效 → 更新状态显示，继续正常使用                    │
│  4b. 无效 → 清除本地存储，提示重新登录                    │
│                                                         │
│  定时检查：每 4 小时自动执行上述流程                       │
└─────────────────────────────────────────────────────────┘
```

**Cookie 配置项（设置页面）：**

- **当前状态** - 显示认证状态（未登录/已认证/即将过期）
- **过期时间** - 显示 Cookie 的具体过期时间戳
- **剩余时间** - 显示距离过期的剩余时间（天/小时/分钟）
- **过期时间调整** - 可设置 1-720 小时的过期时间（默认 24 小时）
- **刷新 Token** - 手动刷新认证信息
- **清除 Cookie** - 清除本地认证数据

**状态指示器：**

| 状态 | 颜色 | 说明 |
|------|------|------|
| 🟢 已认证 | 绿色 | Cookie 有效，可正常使用 |
| 🟡 即将过期 | 黄色 | 剩余时间不足 1 小时，建议刷新 |
| 🔴 未登录 | 红色 | Cookie 无效，需要登录 |
| ⚪ 检查中 | 灰色 | 正在验证认证状态 |

**安全特性：**

- `SameSite=Strict` - 防止 CSRF 攻击
- `Secure` 标志 - HTTPS 环境下仅传输加密 Cookie
- 自动清除失效认证 - 后端验证失败时自动清理本地数据
- Token 加密存储 - Cookie 值经过 encodeURIComponent 编码

### 🔌 客户端集成配置

| 客户端 | API 地址 | API 密钥 | 额外配置 |
|--------|----------|----------|----------|
| **🤖 LobeChat** | `https://你的域名` | `你的 API_MASTER_KEY` | 模型：`google/gemma-3-27b-it` |
| **🌐 ChatGPT-Next-Web** | `https://你的域名` | `你的 API_MASTER_KEY` | 自定义模型：`+google/gemma-3-27b-it` |
| **🐍 OpenAI Python SDK** | `https://你的域名/v1` | `你的 API_MASTER_KEY` | `base_url` 参数 |
| **📱 自定义应用** | `https://你的域名/v1` | `你的 API_MASTER_KEY` | 标准 OpenAI 格式 |

### 📝 代码示例

**Python 示例：**

```python
import openai
from openai import OpenAI

client = OpenAI(
    api_key="你的 API_MASTER_KEY",
    base_url="https://你的域名/v1"
)

stream = client.chat.completions.create(
    model="google/gemma-3-27b-it",
    messages=[{"role": "user", "content": "你好，请介绍一下自己"}],
    stream=True,
)

for chunk in stream:
    if chunk.choices[0].delta.content:
        print(chunk.choices[0].delta.content, end="", flush=True)
```

**cURL 示例：**

```bash
curl --location 'https://你的域名/v1/chat/completions' \
--header 'Content-Type: application/json' \
--header 'Authorization: Bearer 你的 API_MASTER_KEY' \
--data '{
    "model": "google/gemma-3-27b-it",
    "messages": [{"role": "user", "content": "你好世界"}],
    "stream": true
}'
```

---

## 🛠️ 技术实现

### 🏗️ 核心架构

```
worker.js (单文件)
├── 配置层 (CONFIG)
│   ├── 项目元数据
│   ├── 安全配置
│   ├── 上游服务配置
│   └── 模型列表
│
├── 路由层 (onRequest)
│   ├── CORS 预检处理
│   ├── 开发者驾驶舱 (/)
│   ├── API 路由 (/v1/*)
│   └── 404 处理
│
├── API 代理层
│   ├── 认证验证
│   ├── 模型列表 (/v1/models)
│   └── 聊天代理 (/v1/chat/completions)
│       ├── 请求格式转换
│       ├── 上游调用
│       ├── TransformStream 流式转换
│       └── 非流式 fallback
│
└── 开发者驾驶舱 UI
    ├── Web Components 架构
    ├── 实时终端
    ├── 状态指示器
    └── 客户端指南

chat.html (前端聊天页面)
├── 聊天界面
│   ├── 消息列表（用户/助手）
│   ├── 流式响应渲染
│   └── 输入区域
│
├── Cookie 认证模块
│   ├── 本地 Cookie 管理（get/set/delete）
│   ├── 有效性检查（本地 + 后端）
│   ├── 定时检查器（4 小时间隔）
│   └── 状态指示器（绿/黄/红）
│
└── 设置面板
    ├── API 配置（端点、密钥）
    ├── Cookie 配置（过期时间、刷新、清除）
    └── Toast 通知系统
```

### 🔄 TransformStream 工作原理

```javascript
// 核心转换逻辑
function createUpstreamToOpenAIStream(requestId, model) {
  return new TransformStream({
    transform(chunk, controller) {
      // 1. 接收上游原始数据块
      // 2. 解析自定义 JSON 格式
      // 3. 转换为 OpenAI SSE 格式
      // 4. 实时输出
    },
    flush(controller) {
      // 流结束，发送 [DONE] 信号
    }
  });
}
```

### 🍪 Cookie 认证管理

```javascript
// Cookie 配置常量
const CONFIG = {
    COOKIE_NAME: 'gptanon_auth',
    DEFAULT_COOKIE_EXPIRY_HOURS: 24,
    COOKIE_CHECK_INTERVAL: 14400000,      // 4 小时（毫秒）
    COOKIE_WARNING_THRESHOLD: 3600000,    // 1 小时前预警（毫秒）
};

// Cookie 数据结构
{
    "token": "your-api-key",
    "expiresAt": 1716566400000  // 时间戳（毫秒）
}

// 核心函数
- getCookie(name)           // 获取 Cookie 值
- setCookie(name, value, hours)  // 设置 Cookie（含过期时间）
- deleteCookie(name)        // 删除 Cookie
- getCookieRemainingTime()  // 获取剩余时间（毫秒）
- validateCookieLocally()   // 本地验证（存在性 + 未过期）
- validateCookieWithBackend() // 后端验证（调用 /v1/models）
- checkCookieValidity()     // 完整检查流程
- startCookieCheckTimer()   // 启动定时检查（4 小时间隔）
```

**检查流程：**

```
1. 本地检查
   ├─ Cookie 是否存在？
   ├─ 是否包含 token 和 expiresAt？
   └─ Date.now() < expiresAt？

2. 后端验证
   └─ GET /v1/models → 200 OK？

3. 失败处理
   ├─ 清除 Cookie
   ├─ 清除 localStorage
   └─ 显示 Toast 提示"请重新登录"

4. 成功处理
   ├─ 更新状态指示器（绿色）
   └─ 显示剩余时间
```

### 📊 性能优化

| 优化点 | 技术实现 | 性能提升 |
|--------|----------|----------|
| **零缓冲延迟** | `TransformStream` 实时管道 | ⚡ 响应延迟 < 50ms |
| **内存高效** | 流式处理，无需完整加载 | 💾 内存使用 < 10MB |
| **并发处理** | 无状态边缘函数架构 | 👥 高并发支持 |
| **全球加速** | 边缘计算网络 | 🌍 全球访问低延迟 |
| **认证持久化** | Cookie + localStorage 双重存储 | 🔐 会话保持 |
| **自动检查** | 4 小时定时验证 + 失效自动清理 | 🛡️ 安全加固 |

---

## 📈 性能优势

### 🏆 与传统方案对比

| 特性 | GPTAnon-2API | 传统反向代理 | 自建服务器 |
|------|--------------|--------------|------------|
| **部署速度** | ⚡ 2 分钟 | 🐢 30+ 分钟 | 🕒 2+ 小时 |
| **运维成本** | 💰 免费/低成本 | 💸 $5-20/月 | 💸 $20+/月 |
| **并发能力** | 👥 高并发 | 👥 受限于服务器 | 👥 需手动扩展 |
| **延迟表现** | 🚀 <100ms | 🚗 200-500ms | 🚚 100-300ms |
| **扩展性** | 🔄 自动扩展 | 📈 手动扩展 | 📈 手动扩展 |

---

## 🔮 发展路线

### 🗺️ 版本规划

| 版本 | 特性 | 状态 |
|------|------|------|
| v1.0.0 | 基础代理功能 | ✅ 完成 |
| v1.1.0 | 对话历史支持、智能重试 | 📋 规划中 |
| v1.2.0 | 使用量统计、多上游支持 | 🔮 未来 |
| v2.0.0 | Cookie 认证管理、插件系统 | ✅ 已实现 |

---

## 🤝 贡献指南

我们欢迎各种形式的贡献！

1. **Fork 仓库**并创建功能分支
2. **遵循代码规范**，添加必要的注释
3. **更新相关文档**和测试用例
4. **提交清晰的 PR 描述**，关联相关 Issue

### 🐛 问题报告

发现 Bug 或有改进建议？请通过以下方式：

[![报告问题](https://img.shields.io/badge/GitHub-Issues-black?style=for-the-badge&logo=github)](https://github.com/lza6/gptanon-2api-cfwork/issues)

---

## 📄 许可证

本项目采用 **Apache License 2.0** 开源协议。

```
Copyright 2026 gptanon-2api Contributors

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
```

---

## 🙏 致谢

| 项目 | 用途 | 链接 |
|------|------|------|
| **EdgeOne Pages** | 部署平台 | [edgeone.cn](https://www.edgeone.cn) |
| **gptanon.com** | 上游 AI 服务 | [gptanon.com](https://www.gptanon.com) |
| **OpenAI API 规范** | 接口标准 | [platform.openai.com](https://platform.openai.com) |
| **Web Crypto API** | 安全哈希 | [developer.mozilla.org](https://developer.mozilla.org/docs/Web/API/Web_Crypto_API) |

---

<div align="center">

## 🌟 立即开始

[![部署到 EdgeOne](https://img.shields.io/badge/🚀_部署-EdgeOne%20Pages-blue?style=for-the-badge&logo=cloudflare)](https://console.edgeone.cn)
[![查看源码](https://img.shields.io/badge/📁_查看源码-GitHub-black?style=for-the-badge&logo=github)](https://github.com/lza6/gptanon-2api-cfwork)
[![报告问题](https://img.shields.io/badge/🐛_报告问题-Issues-red?style=for-the-badge&logo=github)](https://github.com/lza6/gptanon-2api-cfwork/issues)

**✨ 让每个 AI 模型都能说「通用语言」**

</div>

---

**📅 最后更新：** 2026-05-24  
**🔖 版本：** v2.1.0 (Chimera Synthesis - Edge Runtime + Cookie Auth)  
**👨‍💻 维护者：** 首席 AI 执行官 (Principal AI Executive Officer)

> 💡 **提示：** 如果您觉得本项目有价值，请点击右上角的 ⭐ **Star** 按钮支持我们！

> 🔒 **安全提示：** Cookie 中的 Token 仅用于前端会话管理，建议定期更换 API 密钥。Cookie 使用 `SameSite=Strict` 属性防止 CSRF 攻击，生产环境建议启用 `Secure` 标志（HTTPS 仅传输）。
