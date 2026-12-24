param(
    [Parameter(Mandatory=$true, HelpMessage="请输入你在 GitHub 新建的公开仓库地址，例如 https://github.com/你的用户名/kaoyan28.git")]
    [string]$RepoUrl
)

$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot

if (git remote | Select-String -Pattern "^origin$") {
    git remote set-url origin $RepoUrl
} else {
    git remote add origin $RepoUrl
}

Write-Host "正在通过本地代理 (127.0.0.1:7890) 推送到 GitHub..." -ForegroundColor Cyan
git -c http.sslBackend=openssl -c http.proxy=http://127.0.0.1:7890 push -u origin main

Write-Host "`n推送成功！最后一步：打开仓库 Settings -> Pages -> Build and deployment -> Source 选 'GitHub Actions'，约 30 秒后你的专属手机/平板学习网址即刻上线！" -ForegroundColor Green
