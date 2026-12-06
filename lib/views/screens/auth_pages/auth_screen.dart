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
  final _confirm_password_controller = TextEditingController();
  final _name_controller = TextEditingController();
  var _authType = AuthFormType.login;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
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
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Enter Your password.";
                        }
                        if (value.length < 8) {
                          return "Password must be at least 8 characters.";
                        }
                        return null;
                      },
                      ispassword: true,
                    ),
                    const Gap(30),
                    if (_authType == AuthFormType.sign)
                      CustomTextfield(
                        validator: (value){
                          if(value == null ||value.isEmpty)
                            {return "Please confirm your password.";};
                          if(value != _password_controller.text)
                            return "Passwords do not match.";
                        },
                        hint: "Enter Your Confirm password",
                        label: "Confirm Password",
                        controller: _confirm_password_controller,
                      ),
                    const Gap(10),
                    if (_authType == AuthFormType.login)
                      Align(
                        alignment: Alignment.centerRight,
                        child: CustomTextbotton(
                          tittle: "Forget Your Password ?",

                          ontap: () {
                            Navigator.pushNamed(context, '/forget_pass');
                          },
                        ),
                      ),
                    const Gap(40),
                    CustomBotton(
                      tittle: _authType == AuthFormType.login
                          ? "Login"
                          : "Sign in",
                      ontap: () {
                        if (_formkey.currentState!.validate()) ;
                      },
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
                        tittle: _authType == AuthFormType.sign
                            ? "Or sign up with social account"
                            : "Or Login with social account",
                        font: 15,
                        fontWeight: .normal,
                        color: Colors.black,
                      ),
                    ),
                    const Gap(20),

                    /// Social Login
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomBottonSocial(
                          icon: FontAwesomeIcons.facebook,
                          color: Colors.blue,
                          ontap: () {},
                        ),
                        const Gap(15),
                        CustomBottonSocial(
                          icon: FontAwesomeIcons.google,
                          color: Colors.red,
                          ontap: () {},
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
