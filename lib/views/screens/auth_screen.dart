import 'package:e_commerce_app/utilitles/enums.dart';
import 'package:e_commerce_app/views/screens/widgets/custom_botton.dart';
import 'package:e_commerce_app/views/screens/widgets/custom_botton_social.dart';
import 'package:e_commerce_app/views/screens/widgets/custom_text.dart';
import 'package:e_commerce_app/views/screens/widgets/custom_textbotton.dart';
import 'package:e_commerce_app/views/screens/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formkey = GlobalKey<FormState>();
  final _email_controller = TextEditingController();
  final _password_controller = TextEditingController();
  final _name_controller = TextEditingController();
  var _authType = AuthFormType.login;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Form(
              key: _formkey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(40),
                    CustomText(
                      tittle: _authType == AuthFormType.login
                          ? "Login"
                          : "Sign Up",
                      font: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    const Gap(100),
                
                    if (_authType == AuthFormType.sign)
                      CustomTextfield(
                        textInputType: TextInputType.name,
                        hint: "Enter Your Name",
                        label: "Name",
                        controller: _name_controller,
                      ),
                    const Gap(30),
                
                    CustomTextfield(
                      textInputType: TextInputType.emailAddress,
                      hint: "Enter your email",
                      label: "Email",
                      controller: _email_controller,
                    ),
                    const Gap(30),
                    CustomTextfield(
                      textInputType: TextInputType.visiblePassword,
                      hint: "Enter Your Password",
                      label: "Password",
                      controller: _password_controller,
                      ispassword: true,
                    ),
                    const Gap(10),
                    if (_authType == AuthFormType.login)
                      Align(
                        alignment: Alignment.centerRight,
                        child: CustomTextbotton(
                          tittle: "Forget Your Password ?",
                          ontap: () {},
                        ),
                      ),
                    const Gap(40),
                    CustomBotton(
                      tittle: _authType == AuthFormType.login
                          ? "Login"
                          : "Sign in",
                      ontap: () {},
                    ),
                    const Gap(20),
                    Align(
                      alignment: Alignment.center,
                      child: CustomTextbotton(
                        tittle: _authType == AuthFormType.login
                            ? "Don\'t Have A Account ? Sign In"
                            : "Have A Account ? Login",
                        ontap: () {
                          setState(() {
                            ///if page = login convert to sign
                            if (_authType == AuthFormType.login) {
                              _authType = AuthFormType.sign;
                            } else {
                              ///if page =sign convert to login
                              _authType = AuthFormType.login;
                            }
                          });
                        },
                      ),
                    ),
                
                    const Gap(80),
                    Center(
                      child: CustomText(
                        tittle:_authType== AuthFormType.sign? "Or sign up with social account":"Or Login with social account",
                        font: 15,
                        fontWeight: .normal,
                        color: Colors.black,
                      ),
                    ),
                    const Gap(20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomBottonSocial(
                          icon: FontAwesomeIcons.facebook,
                          color: Colors.blue,
                        ),
                        const Gap(15),
                        CustomBottonSocial(
                          icon: FontAwesomeIcons.google,
                          color: Colors.red,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
