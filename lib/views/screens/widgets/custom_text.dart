import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.tittle,
    required this.font,
    required this.fontWeight,
    required this.color,
    this.textDecoration,
  });
  final String tittle;
  final double font;
  final FontWeight fontWeight;
  final Color color;
  final TextDecoration? textDecoration;

  @override
  Widget build(BuildContext context) {
    return Text(
      tittle,
      style: TextStyle(
        fontSize: font,
        fontWeight: fontWeight,
        color: color,
        decoration: textDecoration,
      ),
    );
  }
}
