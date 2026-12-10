import 'package:e_commerce_app/model/prodact_model.dart';
import 'package:e_commerce_app/views/screens/widgets/home_widgets/custom_rating.dart';
import 'package:e_commerce_app/views/screens/widgets/home_widgets/list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:gap/gap.dart';

import '../widgets/consts/custom_text.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final saleProducts = dummyProdact
        .where((product) => product.dicountValue != null)
        .toList();

    final newProducts = dummyProdact
        .where((product) => product.dicountValue == null)
        .toList();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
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
                  const CustomText(
                    tittle: "Sale",
                    font: 31,
                    fontWeight: .w600,
                    color: Colors.black,
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {},
                    child: CustomText(
                      tittle: "View all",
                      font: 12,
                      fontWeight: .normal,
                      color: Colors.black,
                    ),
                  ),
                  const Gap(20),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const CustomText(
                tittle: "Super summer sale",
                font: 13,
                fontWeight: .w600,
                color: Colors.grey,
              ),
            ),
            const Gap(20),
            SizedBox(
              height: 300,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: saleProducts.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: ListItem(
                      prodactModel: saleProducts[index],
                    ),
                  );
                },
              ),
            ),
            const Gap(20),
        
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const CustomText(
                    tittle: "New",
                    font: 31,
                    fontWeight: .w600,
                    color: Colors.black,
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {},
                    child: CustomText(
                      tittle: "View all",
                      font: 12,
                      fontWeight: .normal,
                      color: Colors.black,
                    ),
                  ),
                  const Gap(20),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const CustomText(
                tittle: "You’ve never seen it before!",
                font: 13,
                fontWeight: .w600,
                color: Colors.grey,
              ),
            ),
            const Gap(20),
            SizedBox(
              height: 300,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: newProducts.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: ListItem(
                      prodactModel: newProducts[index],
                    ),
                  );
                },
              ),
            ),
            const Gap(100)
        
        
        
          ],
        ),
      ),
    );
  }
}
