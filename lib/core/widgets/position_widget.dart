import 'package:flutter/material.dart';

class PositionWidget extends StatelessWidget {
  final Widget widget;
  final double Width;
  final double Height;
  final double? top;
  final double? left;
  final double? bottom;
  final double? right;
  const PositionWidget({
    required this.widget,
    required this.Width,
    required this.Height,
    this.top,
    this.left,
    this.bottom,
    this.right,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      width: Width,
      height: Height,
      top: top ,
      left: left ,
      bottom: bottom ,
      right: right ,
      child: widget,
    );
  }
}
