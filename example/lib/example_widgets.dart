import 'package:flutter/material.dart';

/// 示例 1: Padding 嵌套
class PaddingExample extends StatelessWidget {
  const PaddingExample({super.key});

  @override
  Widget build(BuildContext context) {
    // 应该触发 lint 警告
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text('Hello World'),
    );
  }
}

/// 示例 2: Container 仅用于样式
class ContainerExample extends StatelessWidget {
  const ContainerExample({super.key});

  @override
  Widget build(BuildContext context) {
    // 应该触发 lint 警告
    return Container(
      color: Colors.blue,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      alignment: Alignment.center,
      child: Text('Styled Container'),
    );
  }
}

/// 示例 3: Center widget
class CenterExample extends StatelessWidget {
  const CenterExample({super.key});

  @override
  Widget build(BuildContext context) {
    // 应该触发 lint 警告
    return Center(
      child: Text('Centered Text'),
    );
  }
}

/// 示例 4: Align widget
class AlignExample extends StatelessWidget {
  const AlignExample({super.key});

  @override
  Widget build(BuildContext context) {
    // 应该触发 lint 警告
    return Align(
      alignment: Alignment.topRight,
      child: Icon(Icons.close),
    );
  }
}

/// 示例 5: SizedBox 设置尺寸
class SizedBoxExample extends StatelessWidget {
  const SizedBoxExample({super.key});

  @override
  Widget build(BuildContext context) {
    // 应该触发 lint 警告
    return SizedBox(
      width: 100,
      height: 50,
      child: Text('Sized Box'),
    );
  }
}

/// 示例 6: Opacity widget
class OpacityExample extends StatelessWidget {
  const OpacityExample({super.key});

  @override
  Widget build(BuildContext context) {
    // 应该触发 lint 警告
    return Opacity(
      opacity: 0.5,
      child: Image.network('https://example.com/image.png'),
    );
  }
}

/// 示例 7: 复杂嵌套（多层）
class ComplexNestingExample extends StatelessWidget {
  const ComplexNestingExample({super.key});

  @override
  Widget build(BuildContext context) {
    // 多层嵌套，每层都应该触发警告
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Align(
          alignment: Alignment.center,
          child: Opacity(
            opacity: 0.8,
            child: Text(
              'Complex Widget',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}

/// 示例 8: 正确使用 styled_widget（不应触发警告）
class StyledWidgetExample extends StatelessWidget {
  const StyledWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    // 这是使用 styled_widget 的正确方式，不应该触发警告
    // 注意：需要 import 'package:styled_widget/styled_widget.dart';
    return Text('Styled Widget')
        .textStyle(TextStyle(fontSize: 18, fontWeight: FontWeight.bold))
        .padding(all: 16)
        .backgroundColor(Colors.blue)
        .borderRadius(all: 8)
        .alignment(Alignment.center);
  }
}
