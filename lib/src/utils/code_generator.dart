import 'package:analyzer/dart/ast/ast.dart';

import 'widget_detector.dart';

/// Generates styled_widget code from detected widget patterns.
///
/// This class takes a [WidgetDetector] and produces the equivalent
/// styled_widget extension method calls, handling various widget types
/// and their parameters.
class CodeGenerator {
  /// The detector that identified the widget pattern.
  final WidgetDetector detector;

  CodeGenerator(this.detector);

  /// 转换 Padding widget
  String? convertPadding() {
    final child = detector.childExpression;
    if (child == null) return null;

    final padding = detector.getArgument('padding');
    if (padding == null) return null;

    final childCode = _getExpressionCode(child);
    final paddingCode = _convertPaddingArgument(padding);

    return '$childCode.padding($paddingCode)';
  }

  /// 转换 Container widget
  String? convertContainer() {
    final child = detector.childExpression;
    if (child == null) return null;

    final args = detector.getArgumentsExceptChild();
    String childCode = _getExpressionCode(child);

    // 按顺序应用样式：padding -> decoration/color -> alignment
    if (args.containsKey('padding')) {
      final paddingCode = _convertPaddingArgument(args['padding']!);
      childCode += '.padding($paddingCode)';
    }

    if (args.containsKey('decoration')) {
      final decorationCode = _getExpressionCode(args['decoration']!);
      childCode += '.decorated($decorationCode)';
    } else if (args.containsKey('color')) {
      final colorCode = _getExpressionCode(args['color']!);
      childCode += '.backgroundColor($colorCode)';
    }

    if (args.containsKey('alignment')) {
      final alignmentCode = _getExpressionCode(args['alignment']!);
      childCode += '.alignment($alignmentCode)';
    }

    return childCode;
  }

  /// 转换 Align/Center widget
  String? convertAlignment() {
    final child = detector.childExpression;
    if (child == null) return null;

    final childCode = _getExpressionCode(child);

    if (detector.widgetType == 'Center') {
      return '$childCode.alignment(Alignment.center)';
    } else {
      final alignment = detector.getArgument('alignment');
      if (alignment == null) return null;
      final alignmentCode = _getExpressionCode(alignment);
      return '$childCode.alignment($alignmentCode)';
    }
  }

  /// 转换 SizedBox widget
  String? convertSizedBox() {
    final child = detector.childExpression;
    if (child == null) return null;

    String childCode = _getExpressionCode(child);

    final width = detector.getArgument('width');
    final height = detector.getArgument('height');

    if (width != null) {
      final widthCode = _getExpressionCode(width);
      childCode += '.width($widthCode)';
    }

    if (height != null) {
      final heightCode = _getExpressionCode(height);
      childCode += '.height($heightCode)';
    }

    return childCode;
  }

  /// 转换 Opacity widget
  String? convertOpacity() {
    final child = detector.childExpression;
    if (child == null) return null;

    final opacity = detector.getArgument('opacity');
    if (opacity == null) return null;

    final childCode = _getExpressionCode(child);
    final opacityCode = _getExpressionCode(opacity);

    return '$childCode.opacity($opacityCode)';
  }

  /// 转换 Transform.rotate
  String? convertTransformRotate() {
    final child = detector.childExpression;
    if (child == null) return null;

    final angle = detector.getArgument('angle');
    if (angle == null) return null;

    final childCode = _getExpressionCode(child);
    final angleCode = _getExpressionCode(angle);

    // Transform.rotate 还可能有 origin、alignment 等参数
    final args = detector.getArgumentsExceptChild();
    final params = <String>[];
    params.add('angle: $angleCode');

    if (args.containsKey('origin')) {
      params.add('origin: ${_getExpressionCode(args['origin']!)}');
    }
    if (args.containsKey('alignment')) {
      params.add('alignment: ${_getExpressionCode(args['alignment']!)}');
    }

    return '$childCode.rotate(${params.join(', ')})';
  }

  /// 转换 Transform.scale
  String? convertTransformScale() {
    final child = detector.childExpression;
    if (child == null) return null;

    final scale = detector.getArgument('scale');
    if (scale == null) return null;

    final childCode = _getExpressionCode(child);
    final scaleCode = _getExpressionCode(scale);

    final args = detector.getArgumentsExceptChild();
    final params = <String>[];
    params.add('all: $scaleCode');

    if (args.containsKey('origin')) {
      params.add('origin: ${_getExpressionCode(args['origin']!)}');
    }
    if (args.containsKey('alignment')) {
      params.add('alignment: ${_getExpressionCode(args['alignment']!)}');
    }

    return '$childCode.scale(${params.join(', ')})';
  }

  /// 转换 Transform.translate
  String? convertTransformTranslate() {
    final child = detector.childExpression;
    if (child == null) return null;

    final offset = detector.getArgument('offset');
    if (offset == null) return null;

    final childCode = _getExpressionCode(child);
    final offsetCode = _getExpressionCode(offset);

    return '$childCode.translate(offset: $offsetCode)';
  }

  /// 转换 ClipRRect
  String? convertClipRRect() {
    final child = detector.childExpression;
    if (child == null) return null;

    final childCode = _getExpressionCode(child);
    final borderRadius = detector.getArgument('borderRadius');

    if (borderRadius != null) {
      final brCode = _getExpressionCode(borderRadius);
      // 尝试转换 BorderRadius.circular(8) -> all: 8
      if (brCode.startsWith('BorderRadius.circular(')) {
        final value = brCode.substring(22, brCode.length - 1);
        return '$childCode.borderRadius(all: $value)';
      }
      return '$childCode.clipRRect(borderRadius: $brCode)';
    }

    return '$childCode.clipRRect()';
  }

  /// 转换 ClipOval
  String? convertClipOval() {
    final child = detector.childExpression;
    if (child == null) return null;

    final childCode = _getExpressionCode(child);
    return '$childCode.clipOval()';
  }

  /// 转换 GestureDetector
  String? convertGestureDetector() {
    final child = detector.childExpression;
    if (child == null) return null;

    final childCode = _getExpressionCode(child);
    final args = detector.getArgumentsExceptChild();

    final gestureParams = <String>[];
    for (final entry in args.entries) {
      gestureParams.add('${entry.key}: ${_getExpressionCode(entry.value)}');
    }

    if (gestureParams.isEmpty) return null;

    return '$childCode.gestures(${gestureParams.join(', ')})';
  }

  /// 转换 InkWell
  String? convertInkWell() {
    final child = detector.childExpression;
    if (child == null) return null;

    final childCode = _getExpressionCode(child);

    // InkWell 有涟漪效果，先 .ripple() 再 .gestures()
    final args = detector.getArgumentsExceptChild();
    final gestureParams = <String>[];

    for (final entry in args.entries) {
      // 跳过涟漪相关的参数（由 .ripple() 处理）
      if ([
        'splashColor',
        'highlightColor',
        'borderRadius',
      ].contains(entry.key)) {
        continue;
      }
      gestureParams.add('${entry.key}: ${_getExpressionCode(entry.value)}');
    }

    if (gestureParams.isNotEmpty) {
      return '$childCode.ripple().gestures(${gestureParams.join(', ')})';
    }

    return '$childCode.ripple()';
  }

  /// 转换 BackdropFilter
  String? convertBackdropFilter() {
    final child = detector.childExpression;
    if (child == null) return null;

    final filter = detector.getArgument('filter');
    if (filter == null) return null;

    final childCode = _getExpressionCode(child);
    final filterCode = _getExpressionCode(filter);

    // 尝试检测是否为 ImageFilter.blur
    if (filterCode.contains('ImageFilter.blur(')) {
      // 简单提取 sigmaX 值（假设 sigmaX == sigmaY）
      final match = RegExp(r'sigmaX:\s*(\d+\.?\d*)').firstMatch(filterCode);
      if (match != null) {
        return '$childCode.backgroundBlur(${match.group(1)})';
      }
    }

    return null; // 复杂的 filter 暂不支持
  }

  /// 转换 SingleChildScrollView
  String? convertScrollView() {
    final child = detector.childExpression;
    if (child == null) return null;

    final childCode = _getExpressionCode(child);
    return '$childCode.scrollable()';
  }

  /// 转换 Semantics
  String? convertSemantics() {
    final child = detector.childExpression;
    if (child == null) return null;

    final label = detector.getArgument('label');
    if (label == null) return null;

    final childCode = _getExpressionCode(child);
    final labelCode = _getExpressionCode(label);

    return '$childCode.semanticsLabel($labelCode)';
  }

  /// 转换仅设置 constraints 的 Container
  String? convertConstrainedContainer() {
    final child = detector.childExpression;
    if (child == null) return null;

    final constraints = detector.getArgument('constraints');
    if (constraints == null) return null;

    final childCode = _getExpressionCode(child);
    final constraintsCode = _getExpressionCode(constraints);

    // 尝试解析 BoxConstraints
    if (constraintsCode.startsWith('BoxConstraints(')) {
      final inner = constraintsCode.substring(15, constraintsCode.length - 1);
      return '$childCode.constrained($inner)';
    }

    return '$childCode.constrained($constraintsCode)';
  }

  /// 转换 Container 的 border
  String? convertBorderContainer() {
    final child = detector.childExpression;
    if (child == null) return null;

    final childCode = _getExpressionCode(child);
    final decoration = detector.getArgument('decoration');
    if (decoration == null) return null;

    final decorationCode = _getExpressionCode(decoration);

    // 尝试提取 border 参数
    if (decorationCode.contains('border:')) {
      // 简化处理：直接使用 decorated
      return '$childCode.decorated($decorationCode)';
    }

    return null;
  }

  /// 转换 Material elevation
  String? convertElevation() {
    final child = detector.childExpression;
    if (child == null) return null;

    final elevation = detector.getArgument('elevation');
    if (elevation == null) return null;

    final childCode = _getExpressionCode(child);
    final elevationCode = _getExpressionCode(elevation);

    return '$childCode.elevation($elevationCode)';
  }

  /// 转换渐变背景 Container
  String? convertGradientContainer() {
    final child = detector.childExpression;
    if (child == null) return null;

    final childCode = _getExpressionCode(child);
    final decoration = detector.getArgument('decoration');
    if (decoration == null) return null;

    final decorationCode = _getExpressionCode(decoration);

    // 检测渐变类型
    if (decorationCode.contains('LinearGradient')) {
      // 提取 LinearGradient 参数
      final match = RegExp(
        r'LinearGradient\((.*?)\)',
      ).firstMatch(decorationCode);
      if (match != null) {
        return '$childCode.backgroundLinearGradient(${match.group(1)})';
      }
    } else if (decorationCode.contains('RadialGradient')) {
      final match = RegExp(
        r'RadialGradient\((.*?)\)',
      ).firstMatch(decorationCode);
      if (match != null) {
        return '$childCode.backgroundRadialGradient(${match.group(1)})';
      }
    } else if (decorationCode.contains('SweepGradient')) {
      final match = RegExp(
        r'SweepGradient\((.*?)\)',
      ).firstMatch(decorationCode);
      if (match != null) {
        return '$childCode.backgroundSweepGradient(${match.group(1)})';
      }
    }

    // 通用渐变
    return '$childCode.backgroundGradient($decorationCode)';
  }

  /// 转换 Transform（通用）
  String? convertTransform() {
    final child = detector.childExpression;
    if (child == null) return null;

    final transform = detector.getArgument('transform');
    if (transform == null) return null;

    final childCode = _getExpressionCode(child);
    final transformCode = _getExpressionCode(transform);

    return '$childCode.transform($transformCode)';
  }

  /// 转换 OverflowBox
  String? convertOverflow() {
    final child = detector.childExpression;
    if (child == null) return null;

    final childCode = _getExpressionCode(child);

    // OverflowBox 参数
    final args = detector.getArgumentsExceptChild();
    if (args.isEmpty) {
      return '$childCode.overflow()';
    }

    final params = <String>[];
    for (final entry in args.entries) {
      params.add('${entry.key}: ${_getExpressionCode(entry.value)}');
    }

    return '$childCode.overflow(${params.join(', ')})';
  }

  /// 转换 DefaultTextStyle（textColor）
  String? convertTextColor() {
    final child = detector.childExpression;
    if (child == null) return null;

    final style = detector.getArgument('style');
    if (style == null) return null;

    final childCode = _getExpressionCode(child);
    final styleCode = _getExpressionCode(style);

    // 尝试提取 color
    final match = RegExp(r'color:\s*([^,)]+)').firstMatch(styleCode);
    if (match != null) {
      return '$childCode.textColor(${match.group(1)})';
    }

    return null;
  }

  /// 获取表达式的源代码
  String _getExpressionCode(Expression expr) {
    // 直接使用 AST 节点的 toSource() 方法
    return expr.toSource();
  }

  /// 转换 EdgeInsets 参数为 styled_widget 格式
  String _convertPaddingArgument(Expression padding) {
    final code = _getExpressionCode(padding);

    // EdgeInsets.all(16) -> all: 16
    if (code.startsWith('EdgeInsets.all(')) {
      final value = code.substring(15, code.length - 1);
      return 'all: $value';
    }

    // EdgeInsets.symmetric(horizontal: 20, vertical: 10)
    if (code.startsWith('EdgeInsets.symmetric(')) {
      final args = code.substring(21, code.length - 1);
      return args; // 直接使用参数
    }

    // EdgeInsets.only(left: 10, right: 20, ...)
    if (code.startsWith('EdgeInsets.only(')) {
      final args = code.substring(16, code.length - 1);
      return args;
    }

    // EdgeInsets.fromLTRB(10, 20, 30, 40) -> left: 10, top: 20, right: 30, bottom: 40
    if (code.startsWith('EdgeInsets.fromLTRB(')) {
      final parts = code.substring(20, code.length - 1).split(',');
      if (parts.length == 4) {
        return 'left: ${parts[0].trim()}, top: ${parts[1].trim()}, right: ${parts[2].trim()}, bottom: ${parts[3].trim()}';
      }
    }

    // 其他情况，尝试保留原样
    return code;
  }
}
