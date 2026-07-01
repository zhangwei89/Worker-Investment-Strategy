# 《工薪阶层投资策略》GitHub Pages 发布指南

## 文件说明

docs/          - 网站文件目录（docsify）
deploy.bat    - Windows 一键部署脚本
deploy.sh     - Mac/Linux 部署脚本（如需可自行添加）

## 发布步骤（Windows 用户）

1. 双击运行 deploy.bat
2. 如果提示"未安装 Git"，先安装：https://git-scm.com
3. 如果提示 SSH 权限拒绝，按以下步骤配置 SSH 公钥

## 配置 SSH 公钥（首次）

1. 打开 PowerShell，运行：
   ssh-keygen -t ed25519 -C "your_email@example.com"
   （连续回车三次，不设密码）

2. 复制公钥：
   cat ~/.ssh/id_ed25519.pub
   （或打开文件：C:\\Users\\你的用户名\\.ssh\\id_ed25519.pub）

3. 打开 https://github.com/settings/keys
   点击 New SSH Key，粘贴公钥内容

4. 重新运行 deploy.bat

## 发布步骤（Mac/Linux 用户）

1. 打开终端，进入解压目录
2. 运行：bash deploy.sh

## GitHub Pages 启用步骤

推送成功后：
1. 打开 https://github.com/zhangwei89/Worker-Investment-Strategy/settings/pages
2. Source 选择 "Deploy from a branch"
3. Branch 选择 "main"，目录选 "/docs"
4. 点击 Save
5. 等待 2-5 分钟

## 网站地址

发布成功后访问：
https://zhangwei89.github.io/Worker-Investment-Strategy/

## 更新内容

日常更新只需：
1. 修改 docs/ 下任意文件
2. 双击 deploy.bat 重新推送
3. GitHub Pages 会在 1-2 分钟内自动更新
