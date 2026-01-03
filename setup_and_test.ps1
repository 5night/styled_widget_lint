# styled_widget_lint 安装和测试脚本
# 用法: pwsh.exe -File setup_and_test.ps1

Write-Host "🚀 styled_widget_lint 安装和测试" -ForegroundColor Cyan
Write-Host "=================================" -ForegroundColor Cyan
Write-Host ""

# 检查 Flutter 是否安装
Write-Host "📋 检查 Flutter 环境..." -ForegroundColor Yellow
$flutterVersion = flutter --version 2>&1 | Select-String "Flutter"
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ 错误: 未找到 Flutter，请先安装 Flutter" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Flutter 已安装: $flutterVersion" -ForegroundColor Green
Write-Host ""

# 进入项目目录
$projectRoot = "C:\Projects\tools\styled_widget_lint"
if (-not (Test-Path $projectRoot)) {
    Write-Host "❌ 错误: 项目目录不存在: $projectRoot" -ForegroundColor Red
    exit 1
}
Set-Location $projectRoot

# 安装主项目依赖
Write-Host "📦 安装主项目依赖..." -ForegroundColor Yellow
dart pub get
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ 主项目依赖安装失败" -ForegroundColor Red
    exit 1
}
Write-Host "✅ 主项目依赖安装成功" -ForegroundColor Green
Write-Host ""

# 进入示例项目
Write-Host "📦 安装示例项目依赖..." -ForegroundColor Yellow
Set-Location "$projectRoot\example"
flutter pub get
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ 示例项目依赖安装失败" -ForegroundColor Red
    exit 1
}
Write-Host "✅ 示例项目依赖安装成功" -ForegroundColor Green
Write-Host ""

# 运行 custom_lint 检查
Write-Host "🔍 运行 custom_lint 检查..." -ForegroundColor Yellow
Write-Host "预期会发现多个可转换的 Widget..." -ForegroundColor Gray
Write-Host ""

dart run custom_lint
$lintExitCode = $LASTEXITCODE

Write-Host ""
if ($lintExitCode -eq 0) {
    Write-Host "✅ Lint 检查完成！" -ForegroundColor Green
} else {
    Write-Host "⚠️  Lint 发现了一些问题（这是预期的）" -ForegroundColor Yellow
}
Write-Host ""

# 显示下一步
Write-Host "🎉 安装和测试完成！" -ForegroundColor Cyan
Write-Host ""
Write-Host "📝 下一步操作:" -ForegroundColor Yellow
Write-Host "  1. 用 VS Code 或 Android Studio 打开:" -ForegroundColor White
Write-Host "     $projectRoot\example\lib\example_widgets.dart" -ForegroundColor Gray
Write-Host ""
Write-Host "  2. 查看黄色波浪线提示" -ForegroundColor White
Write-Host ""
Write-Host "  3. 鼠标悬停 → 点击 'Convert to styled_widget'" -ForegroundColor White
Write-Host ""
Write-Host "  4. 查看详细文档:" -ForegroundColor White
Write-Host "     - README.md - 完整文档" -ForegroundColor Gray
Write-Host "     - QUICKSTART.md - 快速开始" -ForegroundColor Gray
Write-Host ""
Write-Host "💡 提示: 如果 IDE 没有显示提示，请重启 IDE 并运行 'flutter pub get'" -ForegroundColor Cyan
