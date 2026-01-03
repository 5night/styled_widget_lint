import 'package:analyzer/error/error.dart';
import 'package:analyzer/source/source_range.dart';
import 'package:custom_lint_builder/custom_lint_builder.dart';

import '../utils/code_generator.dart';
import '../utils/widget_detector.dart';

/// Provides Quick Fix actions to convert nested widgets to styled_widget syntax.
///
/// This fix analyzes detected widget patterns and generates the equivalent
/// styled_widget extension method calls, reducing nesting and improving readability.
class ConvertToStyledWidgetFix extends DartFix {
  @override
  void run(
    CustomLintResolver resolver,
    ChangeReporter reporter,
    CustomLintContext context,
    AnalysisError analysisError,
    List<AnalysisError> others,
  ) {
    context.registry.addInstanceCreationExpression((node) {
      // 只处理当前错误位置的节点
      if (node.offset != analysisError.offset) return;

      final detector = WidgetDetector(node);
      final generator = CodeGenerator(detector);

      String? convertedCode;
      String fixMessage = 'Convert to styled_widget';

      // 根据不同类型生成转换代码
      if (detector.isPadding) {
        convertedCode = generator.convertPadding();
        fixMessage = 'Convert to .padding()';
      } else if (detector.isStyleContainer) {
        convertedCode = generator.convertContainer();
        fixMessage = 'Convert to styled_widget methods';
      } else if (detector.isAlignment) {
        convertedCode = generator.convertAlignment();
        fixMessage = 'Convert to .alignment()';
      } else if (detector.isSizedBox) {
        convertedCode = generator.convertSizedBox();
        fixMessage = 'Convert to .width()/.height()';
      } else if (detector.isOpacity) {
        convertedCode = generator.convertOpacity();
        fixMessage = 'Convert to .opacity()';
      } else if (detector.isTransformRotate) {
        convertedCode = generator.convertTransformRotate();
        fixMessage = 'Convert to .rotate()';
      } else if (detector.isTransformScale) {
        convertedCode = generator.convertTransformScale();
        fixMessage = 'Convert to .scale()';
      } else if (detector.isTransformTranslate) {
        convertedCode = generator.convertTransformTranslate();
        fixMessage = 'Convert to .translate()';
      } else if (detector.isClipRRect) {
        convertedCode = generator.convertClipRRect();
        fixMessage = 'Convert to .clipRRect() or .borderRadius()';
      } else if (detector.isClipOval) {
        convertedCode = generator.convertClipOval();
        fixMessage = 'Convert to .clipOval()';
      } else if (detector.isGestureDetector) {
        convertedCode = generator.convertGestureDetector();
        fixMessage = 'Convert to .gestures()';
      } else if (detector.isInkWell) {
        convertedCode = generator.convertInkWell();
        fixMessage = 'Convert to .ripple()';
      } else if (detector.isBackdropFilter) {
        convertedCode = generator.convertBackdropFilter();
        fixMessage = 'Convert to .backgroundBlur()';
      } else if (detector.isScrollView) {
        convertedCode = generator.convertScrollView();
        fixMessage = 'Convert to .scrollable()';
      } else if (detector.isSemantics) {
        convertedCode = generator.convertSemantics();
        fixMessage = 'Convert to .semanticsLabel()';
      } else if (detector.isConstrainedContainer) {
        convertedCode = generator.convertConstrainedContainer();
        fixMessage = 'Convert to .constrained()';
      } else if (detector.isBorderContainer) {
        convertedCode = generator.convertBorderContainer();
        fixMessage = 'Convert to .border() or .decorated()';
      } else if (detector.isElevatedMaterial) {
        convertedCode = generator.convertElevation();
        fixMessage = 'Convert to .elevation()';
      } else if (detector.isGradientContainer) {
        convertedCode = generator.convertGradientContainer();
        fixMessage = 'Convert to .backgroundGradient()';
      } else if (detector.isTransform) {
        convertedCode = generator.convertTransform();
        fixMessage = 'Convert to .transform()';
      } else if (detector.isOverflowWidget) {
        convertedCode = generator.convertOverflow();
        fixMessage = 'Convert to .overflow()';
      } else if (detector.isTextColorWidget) {
        convertedCode = generator.convertTextColor();
        fixMessage = 'Convert to .textColor()';
      }

      if (convertedCode == null) return;

      final changeBuilder = reporter.createChangeBuilder(
        message: fixMessage,
        priority: 80,
      );

      changeBuilder.addDartFileEdit((builder) {
        builder.addSimpleReplacement(
          SourceRange(node.offset, node.length),
          convertedCode!,
        );
      });
    });
  }
}
