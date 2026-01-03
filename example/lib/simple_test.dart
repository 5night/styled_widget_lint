import 'package:flutter/material.dart';

/// 简单测试：仅 3 个简单 Widget
class SimplePaddingTest extends StatelessWidget {
  const SimplePaddingTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text('Test'),
    );
  }
}

class SimpleCenterTest extends StatelessWidget {
  const SimpleCenterTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Centered'),
    );
  }
}

class SimpleOpacityTest extends StatelessWidget {
  const SimpleOpacityTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.5,
      child: Icon(Icons.star),
    );
  }
}
