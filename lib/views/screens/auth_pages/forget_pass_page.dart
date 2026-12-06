import 'package:e_commerce_app/views/screens/widgets/custom_botton.dart';
import 'package:e_commerce_app/views/screens/widgets/custom_text.dart';
import 'package:e_commerce_app/views/screens/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ForgetPassPage extends StatelessWidget {
  ForgetPassPage({super.key});
  final _forget_pass = TextEditingController();
  final _formkey =GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: Scaffold(
        appBar: AppBar(automaticallyImplyActions: true),
        body: Form(
          key: _formkey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(20),
                const CustomText(
                  tittle: "Forgot password",
                  font: 34,
                  fontWeight: .bold,
                  color: Colors.black,
                ),
                const Gap(50),
                const CustomText(
                  tittle:
                      "Please, enter your email address. You will receive a link to create a new password via email.",
                  font: 14,
                  fontWeight: .normal,
                  color: Colors.black,
                ),
                const Gap(30),
                CustomTextfield(
                  validator: (value){
                    if(value == null || value.isEmpty)
                      {return"Enter Your Email To Reset Your Password.";}
                    return null;
                  },
                  hint: "Enter Your Email :",
                  label: "Email",
                  controller: _forget_pass,
                ),
                const Gap(30),
                CustomBotton(tittle: "Send", ontap: () {
                  if(_formkey.currentState!.validate());
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
