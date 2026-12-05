import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomBottonSocial extends StatelessWidget {
  const CustomBottonSocial({
    super.key,
    required this.icon,
    required this.color,
  });

  final FaIconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: const Color(0xFFFFFFFF),
      ),
      width: 110,
      height: 70,
      child: Center(
        child: FaIcon(
          icon,
          color: color,
          size: 28,
        ),
      ),
    );
  }
}