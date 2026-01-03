import 'package:analyzer/dart/ast/ast.dart';

/// Detects widget types and determines if they can be converted to styled_widget.
///
/// This class analyzes [InstanceCreationExpression] nodes to identify widget
/// patterns that have styled_widget equivalents, such as [Padding], [Container],
/// [Align], [Transform], etc.
class WidgetDetector {
  /// The widget instantiation expression to analyze.
  final InstanceCreationExpression node;

  WidgetDetector(this.node);

  /// Gets the widget type name (e.g., 'Padding', 'Container').
  String get widgetType {
    final type = node.constructorName.type.type;
    return type?.getDisplayString() ?? '';
  }

  /// 检测是否为 Padding widget
  bool get isPadding => widgetType == 'Padding' && hasChild;

  /// 检测是否为仅用于样式的 Container
  bool get isStyleContainer {
    if (widgetType != 'Container') return false;
    if (!hasChild) return false;

    // 检查是否只包含样式相关参数（color, decoration, alignment, padding）
    // 排除有 width/height/constraints 的情况（这些应该用 .constrained()）
    final args = _getNamedArguments();
    final hasStyleProps = args.keys.any(
      (k) => ['color', 'decoration', 'alignment', 'padding'].contains(k),
    );
    final hasLayoutProps = args.keys.any(
      (k) => ['width', 'height', 'constraints'].contains(k),
    );

    return hasStyleProps && !hasLayoutProps;
  }

  /// 检测是否为 Align 或 Center
  bool get isAlignment {
    return (widgetType == 'Align' || widgetType == 'Center') && hasChild;
  }

  /// 检测是否为仅用于尺寸的 SizedBox
  bool get isSizedBox {
    if (widgetType != 'SizedBox') return false;
    if (!hasChild) return false;

    final args = _getNamedArguments();
    // 必须有 width 或 height，且有 child
    return (args.containsKey('width') || args.containsKey('height')) &&
        args.containsKey('child');
  }

  /// 检测是否为 Opacity
  bool get isOpacity => widgetType == 'Opacity' && hasChild;

  /// 检测是否为 Transform.rotate
  bool get isTransformRotate =>
      widgetType == 'Transform' &&
      node.constructorName.name?.name == 'rotate' &&
      hasChild;

  /// 检测是否为 Transform.scale
  bool get isTransformScale =>
      widgetType == 'Transform' &&
      node.constructorName.name?.name == 'scale' &&
      hasChild;

  /// 检测是否为 Transform.translate
  bool get isTransformTranslate =>
      widgetType == 'Transform' &&
      node.constructorName.name?.name == 'translate' &&
      hasChild;

  /// 检测是否为 ClipRRect
  bool get isClipRRect => widgetType == 'ClipRRect' && hasChild;

  /// 检测是否为 ClipOval
  bool get isClipOval => widgetType == 'ClipOval' && hasChild;

  /// 检测是否为 GestureDetector
  bool get isGestureDetector => widgetType == 'GestureDetector' && hasChild;

  /// 检测是否为 InkWell
  bool get isInkWell => widgetType == 'InkWell' && hasChild;

  /// 检测是否为 BackdropFilter
  bool get isBackdropFilter => widgetType == 'BackdropFilter' && hasChild;

  /// 检测是否为 SingleChildScrollView
  bool get isScrollView => widgetType == 'SingleChildScrollView' && hasChild;

  /// 检测是否为 Semantics（仅 label）
  bool get isSemantics {
    if (widgetType != 'Semantics') return false;
    if (!hasChild) return false;
    final args = _getNamedArguments();
    // 只转换简单的 label 场景
    return args.containsKey('label') && args.length == 2; // label + child
  }

  /// 检测是否为仅设置 constraints 的 Container
  bool get isConstrainedContainer {
    if (widgetType != 'Container') return false;
    if (!hasChild) return false;
    final args = _getNamedArguments();
    return args.containsKey('constraints') && !args.containsKey('decoration');
  }

  /// 检测是否为 Container 仅设置 border
  bool get isBorderContainer {
    if (widgetType != 'Container') return false;
    if (!hasChild) return false;
    final args = _getNamedArguments();
    final decoration = args['decoration'];
    // 简化：只检测是否有 decoration 且包含 border
    return decoration != null && decoration.toString().contains('border');
  }

  /// 检测是否为 Material（仅 elevation）
  bool get isElevatedMaterial {
    if (widgetType != 'Material') return false;
    if (!hasChild) return false;
    final args = _getNamedArguments();
    return args.containsKey('elevation');
  }

  /// 检测是否为 Container 设置渐变背景
  bool get isGradientContainer {
    if (widgetType != 'Container') return false;
    if (!hasChild) return false;
    final args = _getNamedArguments();
    final decoration = args['decoration'];
    return decoration != null && decoration.toString().contains('gradient');
  }

  /// 检测是否为 Transform（通用）
  bool get isTransform {
    if (widgetType != 'Transform') return false;
    if (!hasChild) return false;
    // 排除已处理的命名构造器
    final constructorName = node.constructorName.name?.name;
    return constructorName == null ||
        !['rotate', 'scale', 'translate'].contains(constructorName);
  }

  /// 检测是否为 ClipRect + OverflowBox（overflow）
  bool get isOverflowWidget {
    return widgetType == 'OverflowBox' && hasChild;
  }

  /// 检测是否为 DefaultTextStyle（仅 textColor）
  bool get isTextColorWidget {
    if (widgetType != 'DefaultTextStyle') return false;
    if (!hasChild) return false;
    final args = _getNamedArguments();
    final style = args['style'];
    return style != null && style.toString().contains('color');
  }

  /// 检测是否有 child 参数
  bool get hasChild {
    final args = _getNamedArguments();
    return args.containsKey('child');
  }

  /// 获取 child 表达式
  Expression? get childExpression {
    final args = _getNamedArguments();
    return args['child'];
  }

  /// 获取所有命名参数
  Map<String, Expression> _getNamedArguments() {
    final args = <String, Expression>{};
    final argumentList = node.argumentList;

    for (final arg in argumentList.arguments) {
      if (arg is NamedExpression) {
        args[arg.name.label.name] = arg.expression;
      }
    }

    return args;
  }

  /// 获取指定参数的表达式
  Expression? getArgument(String name) {
    return _getNamedArguments()[name];
  }

  /// 获取所有参数（除了 child）
  Map<String, Expression> getArgumentsExceptChild() {
    final args = _getNamedArguments();
    args.remove('child');
    return args;
  }
}
