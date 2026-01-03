# 🚀 快速开始指南

## 5 分钟上手 styled_widget_lint

### 第 1 步：测试示例项目（2 分钟）

```bash
# 1. 进入示例目录
cd C:\Projects\tools\styled_widget_lint\example

# 2. 安装依赖
flutter pub get

# 3. 运行 custom_lint 检查
dart run custom_lint
```

**预期输出**：
```
lib/example_widgets.dart:10:12 • Consider using styled_widget extension methods instead of nested widgets.
lib/example_widgets.dart:23:12 • Consider using styled_widget extension methods instead of nested widgets.
...
```

### 第 2 步：在 IDE 中查看（1 分钟）

1. 用 VS Code 或 Android Studio 打开 `example/lib/example_widgets.dart`
2. 看到黄色波浪线 ~~~~
3. 鼠标悬停 → 显示 "Convert to .padding()"
4. 点击 → 自动转换！

### 第 3 步：应用到您的项目（2 分钟）

#### 3.1 添加依赖

在您的 Flutter 项目的 `pubspec.yaml` 中：

```yaml
dependencies:
  styled_widget: ^0.4.1

dev_dependencies:
  custom_lint: ^0.7.0
  styled_widget_lint:
    path: C:\Projects\tools\styled_widget_lint  # 使用本地路径
```

#### 3.2 配置 analysis_options.yaml

```yaml
analyzer:
  plugins:
    - custom_lint

custom_lint:
  rules:
    - prefer_styled_widget
```

#### 3.3 运行检查

```bash
cd your_flutter_project
flutter pub get
dart run custom_lint
```

---

## 💡 实战技巧

### 技巧 1：批量转换文件

对于有很多嵌套的文件：
1. 打开文件
2. 按 `Ctrl+Shift+A` (或 `Cmd+Shift+A`)
3. 输入 "Fix all"
4. 选择 "Fix all issues in file"

⚠️ **注意**：复杂嵌套需要手动从内到外转换。

### 技巧 2：渐进式迁移

不需要一次性转换整个项目：
1. 先在新代码中使用
2. 旧代码遇到修改时再转换
3. 代码审查时提醒同事使用

### 技巧 3：自定义配置

如果某些文件不想检查（如第三方代码）：

```yaml
# analysis_options.yaml
analyzer:
  exclude:
    - lib/generated/**
    - lib/legacy/**
```

---

## 🐛 常见问题

### Q1: "No issues found" 但明明有嵌套？

**原因**：custom_lint 需要重启
```bash
# 停止后台进程
dart run custom_lint stop

# 重新运行
dart run custom_lint
```

### Q2: IDE 不显示 Quick Fix？

**解决方案**：
1. 确认安装了 Dart/Flutter 插件
2. 重启 IDE
3. 运行 `flutter pub get`
4. 检查 `analysis_options.yaml` 配置

### Q3: 转换后代码格式乱了？

**解决方案**：
```bash
dart format lib/
```

### Q4: 某些 Widget 转换不正确？

这是已知限制。请：
1. 手动调整代码
2. 在 GitHub 提 Issue（附上示例代码）

---

## 📊 效果对比

### 转换前（15 行，5 层嵌套）

```dart
Padding(
  padding: EdgeInsets.all(16),
  child: Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Align(
      alignment: Alignment.center,
      child: Opacity(
        opacity: 0.8,
        child: Text('Hello'),
      ),
    ),
  ),
)
```

### 转换后（5 行，0 层嵌套）

```dart
Text('Hello')
  .opacity(0.8)
  .alignment(Alignment.center)
  .decorated(color: Colors.white, borderRadius: BorderRadius.circular(12))
  .padding(all: 16)
```

**减少 67% 代码行数！**

---

## 🎯 下一步

- [ ] 阅读 [README.md](README.md) 了解更多功能
- [ ] 查看 [example/lib/example_widgets.dart](example/lib/example_widgets.dart) 学习转换模式
- [ ] 在实际项目中测试
- [ ] 给我们反馈 💬

---

**指挥官，开始您的简化之旅吧！** 🚀
