#!/bin/bash

clear
echo "========================================"
echo "HumanOS - 静态网站构建脚本"
echo "========================================"
echo ""

echo "[1/4] 检查 Node.js..."
if ! command -v node &> /dev/null; then
    echo "ERROR: Node.js 未安装！"
    echo "请先安装 Node.js: https://nodejs.org/"
    exit 1
fi
echo "OK: Node.js 已安装"

echo ""
echo "[2/4] 安装依赖..."
npm ci

echo ""
echo "[3/4] 构建生产版本..."
npm run build

echo ""
echo "[4/4] 准备部署文件..."
mkdir -p "deploy/static-site"
cp -r "dist" "deploy/static-site/"
cp "deploy/static-site/.env.production" "dist/" 2>/dev/null || true
cp "deploy/static-site/nginx.conf" "dist/" 2>/dev/null || true

echo ""
echo "========================================"
echo "构建完成！"
echo "========================================"
echo "部署文件位于: dist/"
echo ""
echo "部署方式:"
echo "  1. GitHub Pages: 将 dist 内容推送到 gh-pages 分支"
echo "  2. Vercel: vercel deploy dist"
echo "  3. Netlify: netlify deploy --prod --dir=dist"
echo "  4. Nginx: 将 dist 上传到服务器并配置 nginx.conf"
echo ""
echo "详细说明请查看: deploy/static-site/README.md"
echo ""