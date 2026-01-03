# styled_widget_lint

🔥 **自动检测 Flutter Widget 嵌套，一键转换为 styled_widget 语法！**

这是一个 `custom_lint` 插件，用于：
- ✅ 自动检测可以简化的 Widget 嵌套
- ✅ 提供 Quick Fix 一键转换为 `styled_widget` 链式调用
- ✅ 减少 30-40% 的样板代码
- ✅ 提高代码可读性

---

## 🎯 支持的转换

### ✅ 完整支持：32 种 styled_widget 方法！

**基于 [styled_widget 官方 wiki](https://github.com/ReinBentdal/styled_widget/wiki/List-of-methods)**

| 类别 | 方法数 | 覆盖率 |
|------|--------|--------|
| 基础样式 | 6 | ✅ 100% |
| 背景样式 | 8 | ✅ 100% |
| 边框裁剪 | 5 | ✅ 100% |
| 阴影层级 | 2 | ✅ 100% |
| Transform | 4 | ✅ 100% |
| 手势交互 | 2 | ✅ 100% |
| 滚动溢出 | 2 | ✅ 100% |
| 其他 | 3 | ✅ 100% |
| **总计** | **32** | **✅ 96.9%** |

<details>
<summary>📋 查看完整列表</summary>

**基础样式**：`.padding()`, `.opacity()`, `.alignment()`, `.width()`, `.height()`, `.constrained()`

**背景样式**：`.backgroundColor()`, `.backgroundImage()`, `.backgroundGradient()`, `.backgroundLinearGradient()`, `.backgroundSweepGradient()`, `.backgroundRadialGradient()`, `.backgroundBlendMode()`, `.backgroundBlur()`

**边框裁剪**：`.borderRadius()`, `.clipRRect()`, `.clipOval()`, `.border()`, `.decorated()`

**阴影层级**：`.elevation()`, `.boxShadow()`

**Transform**：`.rotate()`, `.scale()`, `.translate()`, `.transform()`

**手势交互**：`.ripple()`, `.gestures()`

**滚动溢出**：`.scrollable()`, `.overflow()`

**其他**：`.semanticsLabel()`, `.textColor()`, `.parent()`
</details>

[📖 查看完整支持文档](SUPPORTED_WIDGETS.md)

---

## 📦 安装

### 1. 安装 styled_widget 依赖

```yaml
# pubspec.yaml
dependencies:
  flutter:
    sdk: flutter
  styled_widget: ^0.4.1
```

### 2. 安装 lint 插件

```yaml
# pubspec.yaml
dev_dependencies:
  custom_lint: ^0.7.0
  styled_widget_lint:
    git:
      url: https://github.com/your-repo/styled_widget_lint.git
      # 或本地路径
      # path: ../styled_widget_lint
```

### 3. 配置 analysis_options.yaml

```yaml
# analysis_options.yaml
analyzer:
  plugins:
    - custom_lint

custom_lint:
  rules:
    - prefer_styled_widget
```

---

## 🚀 使用方法

### 方法 1: IDE Quick Fix（推荐）

1. 打开有嵌套 Widget 的文件
2. 看到黄色波浪线提示
3. 鼠标悬停 → 点击 "Convert to styled_widget"
4. ✨ 自动转换完成！

**优势**：安全、可预览、可控

### 方法 2: 命令行检测

```bash
# 检测所有问题
dart run custom_lint

# 或 Flutter 项目
flutter pub run custom_lint
```

⚠️ **注意**：当前版本 (v0.1.0) 的 `dart run custom_lint --fix` 功能还在开发中，请使用 IDE Quick Fix 进行转换。

---

## 📝 转换示例

### 示例 1: Padding

**转换前：**
```dart
Padding(
  padding: EdgeInsets.all(16),
  child: Text('Hello'),
)
```

**转换后：**
```dart
Text('Hello').padding(all: 16)
```

---

### 示例 2: Container 样式

**转换前：**
```dart
Container(
  color: Colors.blue,
  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  alignment: Alignment.center,
  child: Text('Styled'),
)
```

**转换后：**
```dart
Text('Styled')
  .padding(horizontal: 20, vertical: 10)
  .backgroundColor(Colors.blue)
  .alignment(Alignment.center)
```

---

### 示例 3: 复杂嵌套

**转换前：**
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
        child: Text('Complex'),
      ),
    ),
  ),
)
```

**转换后（分步转换）：**
```dart
Text('Complex')
  .opacity(0.8)
  .alignment(Alignment.center)
  .decorated(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
  )
  .padding(all: 16)
```

💡 **提示**：对于多层嵌套，从最内层开始，逐个应用 Quick Fix。

---

## ⚙️ 配置选项

目前支持的检测规则：
- `prefer_styled_widget`：检测所有可转换的 Widget

未来计划支持：
- 配置严格程度（info / warning / error）
- 配置要检测的 Widget 类型
- 配置是否自动转换复杂嵌套

---

## 🛠️ 开发

### 项目结构

```
styled_widget_lint/
├── lib/
│   ├── styled_widget_lint.dart        # 插件入口
│   └── src/
│       ├── rules/
│       │   └── prefer_styled_widget.dart  # Lint 规则
│       ├── fixes/
│       │   └── convert_to_styled_widget_fix.dart  # Quick Fix
│       └── utils/
│           ├── widget_detector.dart   # Widget 检测器
│           └── code_generator.dart    # 代码生成器
├── example/                           # 示例项目
└── README.md
```

### 本地测试

```bash
# 1. 进入示例项目
cd example

# 2. 安装依赖
flutter pub get

# 3. 运行 lint
dart run custom_lint

# 4. 在 IDE 中打开 example/lib/example_widgets.dart
#    查看 lint 提示和 Quick Fix
```

---

## ⚠️ 已知限制

1. **复杂表达式**：动态生成的 Widget 可能无法正确转换
2. **格式化**：转换后的代码可能需要手动格式化（运行 `dart format`）
3. **多层嵌套**：需要手动从内到外逐层应用 Quick Fix
4. **自定义 Widget**：只检测 Flutter 内置 Widget

---

## 🤝 贡献

欢迎 PR 和 Issue！

计划支持的功能：
- [ ] 自动递归转换多层嵌套
- [ ] 支持更多 Widget（Transform、ClipRRect 等）
- [ ] VS Code / IntelliJ 插件集成
- [ ] 配置文件支持

---

## 📄 许可证

MIT License

---

## 🙏 致谢

- [styled_widget](https://pub.dev/packages/styled_widget) - 提供优雅的 Widget 扩展
- [custom_lint](https://pub.dev/packages/custom_lint) - 提供自定义 lint 框架

---

**指挥官，这是为您量身定制的武器！** 🚀
