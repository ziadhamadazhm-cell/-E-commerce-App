import 'package:flutter/material.dart';

import 'custom_text.dart';
class CustomTextbotton extends StatelessWidget {
  const CustomTextbotton({super.key, required this.tittle, required this.ontap});
  final String tittle;
  final VoidCallback ontap;

  @override
  Widget build(BuildContext context) {
    return
      TextButton(
        onPressed: ontap,
        child: CustomText(
          tittle:tittle,
          font: 16,
          fontWeight: .w600,
          color: Colors.black,
          textDecoration: TextDecoration.underline,
        ),
      );
  }
}
