import 'package:flutter/material.dart';
import 'package:tasky/core/colors/colors.dart';

class TextWidget extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color? color;
  final FontWeight fontWeight;
  final TextAlign textAlign;

  const TextWidget({
    super.key,
    required this.text,
    this.fontSize = 14,
    this.color ,
    this.fontWeight = FontWeight.w400,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        fontFamily: 'Spline Sans',
        fontSize: fontSize,
        color: color ?? Theme.of(context).textTheme.bodyMedium?.color,
        fontWeight: fontWeight,
      ),
    );
  }
}
