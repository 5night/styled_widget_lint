# 发布到 pub.dev 脚本
# 临时取消中国镜像，使用官方 pub.dev

Write-Host "准备发布到 pub.dev..." -ForegroundColor Green

# 保存原始环境变量
$originalPubUrl = $env:PUB_HOSTED_URL
$originalStorageUrl = $env:FLUTTER_STORAGE_BASE_URL

# 临时删除镜像环境变量（必须删除，不能设为空字符串）
Remove-Item Env:\PUB_HOSTED_URL -ErrorAction SilentlyContinue
Remove-Item Env:\FLUTTER_STORAGE_BASE_URL -ErrorAction SilentlyContinue

Write-Host "已切换到官方 pub.dev" -ForegroundColor Yellow

# 发布
dart pub publish

# 恢复原始环境变量
if ($originalPubUrl) { $env:PUB_HOSTED_URL = $originalPubUrl }
if ($originalStorageUrl) { $env:FLUTTER_STORAGE_BASE_URL = $originalStorageUrl }

Write-Host "环境变量已恢复" -ForegroundColor Green
