# HumanOS 纯前端静态网站部署指南

## 📁 部署文件说明

本目录用于纯前端静态网站部署，适合以下平台：
- GitHub Pages
- Vercel
- Netlify
- Cloudflare Pages
- 任何静态网站托管服务

## 🚀 部署步骤

### 方法一：GitHub Pages

1. 修改 `.env.production` 中的 `VITE_API_BASE_URL` 为你的后端API地址

2. 在 GitHub 仓库中设置：
   - Settings → Pages → Source: GitHub Actions

3. GitHub Actions 会自动构建和部署

### 方法二：Vercel / Netlify / Cloudflare Pages

1. 修改 `.env.production` 中的 `VITE_API_BASE_URL` 为你的后端API地址

2. 直接连接你的 GitHub 仓库到对应平台

3. 构建命令：`npm run build`
4. 输出目录：`dist`

### 方法三：自建 Nginx 服务器

1. 修改 `.env.production` 中的 `VITE_API_BASE_URL` 为你的后端API地址

2. 构建前端：
   ```bash
   npm install
   npm run build
   ```

3. 将 `dist` 目录上传到服务器（如 `/var/www/humanos`）

4. 修改 `nginx.conf` 中的 `server_name` 为你的域名

5. 重载 Nginx：
   ```bash
   sudo nginx -t
   sudo systemctl reload nginx
   ```

## ⚠️ 注意事项

- 纯前端部署需要后端API服务正常运行
- 默认API地址：`https://api.humanos.ai`
- 如需修改API地址，修改 `.env.production` 后重新构建

## 🔧 API 地址配置

编辑 `.env.production` 文件：

```env
VITE_API_BASE_URL=https://你的API地址.com
```