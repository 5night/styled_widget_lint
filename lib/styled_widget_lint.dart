import 'package:custom_lint_builder/custom_lint_builder.dart';

import 'src/rules/prefer_styled_widget.dart';

/// Creates the styled_widget_lint plugin instance.
PluginBase createPlugin() => _StyledWidgetLint();

/// Custom lint plugin for detecting widgets that can use styled_widget.
class _StyledWidgetLint extends PluginBase {
  @override
  List<LintRule> getLintRules(CustomLintConfigs configs) => [
    const PreferStyledWidget(),
  ];
}
