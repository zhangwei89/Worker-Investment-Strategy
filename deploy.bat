@echo off
echo ==========================================
echo   《工薪阶层投资策略》GitHub Pages 发布脚本
echo ==========================================
echo.

:: 检查 git 是否安装
git --version >nul 2>&1
if errorlevel 1 (
    echo [错误] 未安装 Git，请先安装 Git: https://git-scm.com
    pause
    exit /b 1
)

:: 初始化仓库（已有则跳过）
if not exist ".git" (
    echo [1/5] 初始化 Git 仓库...
    git init
    git remote add origin git@github.com:zhangwei89/Worker-Investment-Strategy.git
) else (
    echo [1/5] Git 仓库已存在
)

:: 添加所有文件
echo [2/5] 添加所有文件到 Git...
git add -A

:: 提交
echo [3/5] 提交到本地...
git commit -m "feat: 初始版本 - 31章正文 + 6个附录"

:: 推送到 GitHub
echo [4/5] 推送到 GitHub...
echo.
echo   首次推送可能需要 SSH 认证
echo   如果提示权限拒绝，请先配置 SSH 公钥
echo   详见: https://github.com/settings/keys
echo.
git push -u origin main --force

echo.
echo [5/5] 完成！
echo.
echo ==========================================
echo 下一步：启用 GitHub Pages
echo   1. 打开 https://github.com/zhangwei89/Worker-Investment-Strategy/settings/pages
echo   2. Source 选择 "Deploy from a branch"
echo   3. Branch 选择 "main" / "/docs"
echo   4. 点击 Save
echo   5. 等待 2-5 分钟，网站将上线
echo ==========================================
pause
