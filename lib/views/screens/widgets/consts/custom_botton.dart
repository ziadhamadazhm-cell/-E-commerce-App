import 'package:flutter/material.dart';

import 'custom_text.dart';
class CustomBotton extends StatelessWidget {
  const CustomBotton({super.key, required this.tittle, required this.ontap});
  final String tittle;
  final VoidCallback ontap;


  @override
  Widget build(BuildContext context) {
    return  InkWell(
     onTap: ontap,
      child: Container(
        decoration: BoxDecoration(
            borderRadius:BorderRadius.circular(20),
            color: Colors.red
        ),
        height: 48,width: double.infinity,
        child: Center(child: CustomText(tittle: tittle, font: 25, fontWeight: .normal, color: Colors.white)),
      ),
    );
  }
}
