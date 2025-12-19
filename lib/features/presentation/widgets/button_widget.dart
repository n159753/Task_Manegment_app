import 'package:flutter/material.dart';
import 'package:tasky/core/colors/colors.dart';

class ButtonWidget extends StatelessWidget {
  final String btntxt;
  final VoidCallback onPressed;
  final Size? size;
  final Color? backgroundColor;
  final Color? textColor;

  const ButtonWidget({
    super.key,
    required this.btntxt,
    required this.onPressed,
    this.size,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? Theme.of(context).primaryColor,
        minimumSize: size ?? const Size(358, 48),
        maximumSize: size ?? const Size(480, 48),
      ),
      child: Text(
        btntxt,
        style: TextStyle(
          fontFamily: 'Spline Sans',
          color: textColor ?? Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
