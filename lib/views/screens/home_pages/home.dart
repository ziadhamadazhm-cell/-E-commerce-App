import 'package:e_commerce_app/views/screens/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: .start,
        children: [
          Stack(
            children: [
              Image.asset(
                "assets/images/background.png",
                fit: BoxFit.cover,
                width: double.infinity,
              ),
              Positioned(
                top: 150,
                child: CustomText(
                  tittle: "Street clothes",
                  font: 34,
                  fontWeight: .bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
       const Gap(30),
       Padding(
         padding: const EdgeInsets.symmetric(horizontal: 20),
         child: Row(
           children: [
             const CustomText(tittle: "Sale", font: 31, fontWeight: .w600, color: Colors.black),
             const Spacer(),
              InkWell(
                onTap: () {

                },
                  child: CustomText(tittle: "View all", font: 12, fontWeight: .normal, color: Colors.black)),



           ],
         ),
       ) ,Padding(
         padding: const EdgeInsets.symmetric(horizontal: 20),
         child: const CustomText(tittle: "Super summer sale", font: 13, fontWeight: .w600, color: Colors.grey),
       ),],

      ),
    );
  }
}
