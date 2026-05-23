#!/bin/bash
# EdgeOne Pages 部署脚本
# 部署 gptanon-2api 到 EdgeOne Pages

set -e

PROJECT_NAME="gptanon-2api"

echo "🚀 开始部署 ${PROJECT_NAME} 到 EdgeOne Pages..."

# 1. 检查必要文件
if [ ! -f "worker.js" ]; then
    echo "❌ 错误: worker.js 不存在"
    exit 1
fi

if [ ! -f "edgeone.json" ]; then
    echo "⚠️  警告: edgeone.json 不存在，将使用默认配置"
fi

# 2. 登录 EdgeOne (如未登录)
echo "📋 检查登录状态..."
edgeone whoami || {
    echo "🔐 需要登录 EdgeOne，请运行: edgeone login"
    exit 1
}

# 3. 部署项目
echo "📦 部署项目..."
edgeone pages deploy . \
    --project-name ${PROJECT_NAME} \
    --functions worker.js

echo ""
echo "✅ 部署完成！"
echo "📁 项目文件:"
echo "   - worker.js    (Serverless 函数)"
echo "   - edgeone.json (项目配置)"
echo "   - chat.html    (聊天页面)"
echo ""
echo "🌐 部署后配置环境变量:"
echo "   API_MASTER_KEY   - API 密钥（建议修改默认值）"
echo "   UPSTREAM_URL     - 上游服务地址"
echo "   UPSTREAM_ORIGIN  - 上游源地址"
