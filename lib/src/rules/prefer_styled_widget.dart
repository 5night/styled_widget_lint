import 'package:analyzer/error/listener.dart';
import 'package:custom_lint_builder/custom_lint_builder.dart';

import '../fixes/convert_to_styled_widget_fix.dart';
import '../utils/widget_detector.dart';

/// Detects nested Flutter widgets that can be simplified using styled_widget.
///
/// This lint rule identifies common widget patterns like [Padding], [Container],
/// [Align], [Transform], etc. and suggests using styled_widget extension methods
/// instead to reduce nesting and improve code readability.
///
/// Supports 32 styled_widget methods across 8 categories:
/// - Basic styles: padding, opacity, alignment, width, height, constrained
/// - Background styles: backgroundColor, backgroundImage, gradient variants, backgroundBlur
/// - Borders & clipping: borderRadius, clipRRect, clipOval, border, decorated
/// - Shadows: elevation, boxShadow
/// - Transforms: rotate, scale, translate, transform
/// - Gestures: gestures, ripple
/// - Scrolling: scrollable, overflow
/// - Other: semanticsLabel, textColor
class PreferStyledWidget extends DartLintRule {
  const PreferStyledWidget() : super(code: _code);

  static const _code = LintCode(
    name: 'prefer_styled_widget',
    problemMessage:
        'Consider using styled_widget extension methods instead of nested widgets.',
    correctionMessage:
        'Use .padding(), .alignment(), .backgroundColor() etc. to reduce nesting.',
  );

  @override
  void run(
    CustomLintResolver resolver,
    ErrorReporter reporter,
    CustomLintContext context,
  ) {
    context.registry.addInstanceCreationExpression((node) {
      final detector = WidgetDetector(node);

      // 检测 Padding widget
      if (detector.isPadding) {
        reporter.atNode(node, _code, data: {'type': 'padding', 'node': node});
      }

      // 检测 Container（仅用于样式）
      if (detector.isStyleContainer) {
        reporter.atNode(node, _code, data: {'type': 'container', 'node': node});
      }

      // 检测 Align/Center
      if (detector.isAlignment) {
        reporter.atNode(node, _code, data: {'type': 'alignment', 'node': node});
      }

      // 检测 SizedBox（仅用于尺寸）
      if (detector.isSizedBox) {
        reporter.atNode(node, _code, data: {'type': 'sized_box', 'node': node});
      }

      // 检测 Opacity
      if (detector.isOpacity) {
        reporter.atNode(node, _code, data: {'type': 'opacity', 'node': node});
      }

      // 检测 Transform 系列
      if (detector.isTransformRotate) {
        reporter.atNode(
          node,
          _code,
          data: {'type': 'transform_rotate', 'node': node},
        );
      }

      if (detector.isTransformScale) {
        reporter.atNode(
          node,
          _code,
          data: {'type': 'transform_scale', 'node': node},
        );
      }

      if (detector.isTransformTranslate) {
        reporter.atNode(
          node,
          _code,
          data: {'type': 'transform_translate', 'node': node},
        );
      }

      // 检测 Clip 系列
      if (detector.isClipRRect) {
        reporter.atNode(
          node,
          _code,
          data: {'type': 'clip_rrect', 'node': node},
        );
      }

      if (detector.isClipOval) {
        reporter.atNode(node, _code, data: {'type': 'clip_oval', 'node': node});
      }

      // 检测手势
      if (detector.isGestureDetector) {
        reporter.atNode(
          node,
          _code,
          data: {'type': 'gesture_detector', 'node': node},
        );
      }

      if (detector.isInkWell) {
        reporter.atNode(node, _code, data: {'type': 'ink_well', 'node': node});
      }

      // 检测其他
      if (detector.isBackdropFilter) {
        reporter.atNode(
          node,
          _code,
          data: {'type': 'backdrop_filter', 'node': node},
        );
      }

      if (detector.isScrollView) {
        reporter.atNode(
          node,
          _code,
          data: {'type': 'scroll_view', 'node': node},
        );
      }

      if (detector.isSemantics) {
        reporter.atNode(node, _code, data: {'type': 'semantics', 'node': node});
      }

      if (detector.isConstrainedContainer) {
        reporter.atNode(
          node,
          _code,
          data: {'type': 'constrained_container', 'node': node},
        );
      }

      // 检测新增的 Widget
      if (detector.isBorderContainer) {
        reporter.atNode(
          node,
          _code,
          data: {'type': 'border_container', 'node': node},
        );
      }

      if (detector.isElevatedMaterial) {
        reporter.atNode(
          node,
          _code,
          data: {'type': 'elevated_material', 'node': node},
        );
      }

      if (detector.isGradientContainer) {
        reporter.atNode(
          node,
          _code,
          data: {'type': 'gradient_container', 'node': node},
        );
      }

      if (detector.isTransform) {
        reporter.atNode(node, _code, data: {'type': 'transform', 'node': node});
      }

      if (detector.isOverflowWidget) {
        reporter.atNode(
          node,
          _code,
          data: {'type': 'overflow_widget', 'node': node},
        );
      }

      if (detector.isTextColorWidget) {
        reporter.atNode(
          node,
          _code,
          data: {'type': 'text_color_widget', 'node': node},
        );
      }
    });
  }

  @override
  List<Fix> getFixes() => [ConvertToStyledWidgetFix()];
}
