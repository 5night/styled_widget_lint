import 'dart:ui';
import 'package:flutter/material.dart';

/// 完整测试：所有支持的 Widget 转换（32 种方法）

// ========== 1. 基础样式（6个）==========

/// 1. Padding → .padding()
class Test01Padding extends StatelessWidget {
  const Test01Padding({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text('Test Padding'),
    );
  }
}

/// 2. Opacity → .opacity()
class Test02Opacity extends StatelessWidget {
  const Test02Opacity({super.key});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.5,
      child: Text('Half Transparent'),
    );
  }
}

/// 3. Align → .alignment()
class Test03Align extends StatelessWidget {
  const Test03Align({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: Icon(Icons.close),
    );
  }
}

/// 4. Center → .alignment(Alignment.center)
class Test04Center extends StatelessWidget {
  const Test04Center({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Centered'),
    );
  }
}

/// 5. SizedBox(width:) → .width()
class Test05Width extends StatelessWidget {
  const Test05Width({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      child: Text('Width'),
    );
  }
}

/// 6. SizedBox(height:) → .height()
class Test06Height extends StatelessWidget {
  const Test06Height({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: Text('Height'),
    );
  }
}

/// 7. Container(constraints:) → .constrained()
class Test07Constrained extends StatelessWidget {
  const Test07Constrained({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        minWidth: 100,
        maxWidth: 200,
        minHeight: 50,
        maxHeight: 100,
      ),
      child: Text('Constrained'),
    );
  }
}

// ========== 2. 背景样式（8个）==========

/// 8. Container(color:) → .backgroundColor()
class Test08BackgroundColor extends StatelessWidget {
  const Test08BackgroundColor({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      child: Text('Background Color'),
    );
  }
}

/// 9. Container + DecorationImage → .backgroundImage()
class Test09BackgroundImage extends StatelessWidget {
  const Test09BackgroundImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage('https://example.com/bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Text('Background Image'),
    );
  }
}

/// 10. Container + Gradient → .backgroundGradient()
class Test10BackgroundGradient extends StatelessWidget {
  const Test10BackgroundGradient({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.red, Colors.orange],
        ),
      ),
      child: Text('Generic Gradient'),
    );
  }
}

/// 11. Container + LinearGradient → .backgroundLinearGradient()
class Test11LinearGradient extends StatelessWidget {
  const Test11LinearGradient({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue, Colors.purple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Text('Linear Gradient'),
    );
  }
}

/// 12. Container + RadialGradient → .backgroundRadialGradient()
class Test12RadialGradient extends StatelessWidget {
  const Test12RadialGradient({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          colors: [Colors.yellow, Colors.orange],
          center: Alignment.center,
          radius: 0.5,
        ),
      ),
      child: Text('Radial Gradient'),
    );
  }
}

/// 13. Container + SweepGradient → .backgroundSweepGradient()
class Test13SweepGradient extends StatelessWidget {
  const Test13SweepGradient({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: SweepGradient(
          colors: [Colors.red, Colors.blue, Colors.green, Colors.red],
          center: Alignment.center,
        ),
      ),
      child: Text('Sweep Gradient'),
    );
  }
}

/// 14. Container + backgroundBlendMode → .backgroundBlendMode()
class Test14BackgroundBlendMode extends StatelessWidget {
  const Test14BackgroundBlendMode({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.red,
        backgroundBlendMode: BlendMode.multiply,
      ),
      child: Text('Blend Mode'),
    );
  }
}

/// 15. BackdropFilter → .backgroundBlur()
class Test15BackgroundBlur extends StatelessWidget {
  const Test15BackgroundBlur({super.key});

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
      child: Container(
        color: Colors.black.withOpacity(0.1),
        child: Text('Blurred Background'),
      ),
    );
  }
}

// ========== 3. 边框和裁剪（5个）==========

/// 16. ClipRRect → .borderRadius() / .clipRRect()
class Test16ClipRRect extends StatelessWidget {
  const Test16ClipRRect({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network('https://example.com/image.png'),
    );
  }
}

/// 17. ClipOval → .clipOval()
class Test17ClipOval extends StatelessWidget {
  const Test17ClipOval({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Image.network('https://example.com/avatar.png'),
    );
  }
}

/// 18. Container + border → .border()
class Test18Border extends StatelessWidget {
  const Test18Border({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.red, width: 2),
      ),
      child: Text('With Border'),
    );
  }
}

/// 19. Container + boxShadow → .boxShadow()
class Test19BoxShadow extends StatelessWidget {
  const Test19BoxShadow({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Text('With Shadow'),
    );
  }
}

/// 20. DecoratedBox → .decorated()
class Test20Decorated extends StatelessWidget {
  const Test20Decorated({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.amber,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Text('Decorated'),
      ),
    );
  }
}

// ========== 4. 阴影和层级（2个）==========

/// 21. Material(elevation:) → .elevation()
class Test21Elevation extends StatelessWidget {
  const Test21Elevation({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Text('Elevated Card'),
      ),
    );
  }
}

// ========== 5. Transform 系列（4个）==========

/// 22. Transform.rotate → .rotate()
class Test22TransformRotate extends StatelessWidget {
  const Test22TransformRotate({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 0.5,
      child: Icon(Icons.star),
    );
  }
}

/// 23. Transform.scale → .scale()
class Test23TransformScale extends StatelessWidget {
  const Test23TransformScale({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 1.5,
      child: Icon(Icons.favorite),
    );
  }
}

/// 24. Transform.translate → .translate()
class Test24TransformTranslate extends StatelessWidget {
  const Test24TransformTranslate({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(10, 20),
      child: Text('Moved'),
    );
  }
}

/// 25. Transform(matrix:) → .transform()
class Test25Transform extends StatelessWidget {
  const Test25Transform({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform(
      transform: Matrix4.rotationZ(0.3),
      child: Text('Matrix Transform'),
    );
  }
}

// ========== 6. 手势和交互（2个）==========

/// 26. GestureDetector → .gestures()
class Test26GestureDetector extends StatelessWidget {
  const Test26GestureDetector({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => print('Tapped'),
      onLongPress: () => print('Long pressed'),
      child: Text('Tap me'),
    );
  }
}

/// 27. InkWell → .ripple()
class Test27InkWell extends StatelessWidget {
  const Test27InkWell({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => print('Tapped with ripple'),
      child: Container(
        padding: EdgeInsets.all(16),
        child: Text('Ripple Effect'),
      ),
    );
  }
}

// ========== 7. 滚动和溢出（2个）==========

/// 28. SingleChildScrollView → .scrollable()
class Test28Scrollable extends StatelessWidget {
  const Test28Scrollable({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: List.generate(20, (i) => Text('Item $i')),
      ),
    );
  }
}

/// 29. OverflowBox → .overflow()
class Test29Overflow extends StatelessWidget {
  const Test29Overflow({super.key});

  @override
  Widget build(BuildContext context) {
    return OverflowBox(
      maxWidth: 200,
      maxHeight: 200,
      child: Container(
        width: 300,
        height: 300,
        color: Colors.red,
        child: Text('Overflow Box'),
      ),
    );
  }
}

// ========== 8. 可访问性和其他（3个）==========

/// 30. Semantics → .semanticsLabel()
class Test30Semantics extends StatelessWidget {
  const Test30Semantics({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Close button',
      child: IconButton(
        icon: Icon(Icons.close),
        onPressed: () {},
      ),
    );
  }
}

/// 31. DefaultTextStyle → .textColor()
class Test31TextColor extends StatelessWidget {
  const Test31TextColor({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTextStyle(
      style: TextStyle(color: Colors.red),
      child: Text('Red Text'),
    );
  }
}

// ========== 复杂组合 ==========

/// 32. 复杂嵌套组合
class Test32ComplexNesting extends StatelessWidget {
  const Test32ComplexNesting({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Opacity(
        opacity: 0.9,
        child: Transform.scale(
          scale: 1.1,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: GestureDetector(
              onTap: () => print('Complex tap'),
              child: Container(
                color: Colors.blue,
                padding: EdgeInsets.all(12),
                child: Center(
                  child: Text(
                    'Complex Widget',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ========== Container 多属性组合 ==========

/// 33. Container 完整装饰示例
class Test33ContainerFull extends StatelessWidget {
  const Test33ContainerFull({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
        border: Border.all(color: Colors.grey, width: 1),
      ),
      alignment: Alignment.center,
      child: Text('Full Container'),
    );
  }
}
