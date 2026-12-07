import 'package:e_commerce_app/utilitles/enums.dart';
import 'package:e_commerce_app/utilitles/routs.dart';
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
  final _nameFocasNode = FocusNode();
  final _emailFocasNode = FocusNode();
  final _passFocasNode = FocusNode();
  final _consfirm_passFocasNode = FocusNode();

  @override
  void dispose() {
    _email_controller.dispose();
    _password_controller.dispose();
    _confirm_password_controller.dispose();
    _name_controller.dispose();

    @override
    void dispose() {
      _email_controller.dispose();
      _password_controller.dispose();
      _confirm_password_controller.dispose();
      _name_controller.dispose();

      _nameFocasNode.dispose();
      _emailFocasNode.dispose();
      _passFocasNode.dispose();
      _consfirm_passFocasNode.dispose();

      super.dispose();
    }

    super.dispose();
  }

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
                        focusNode: _nameFocasNode,
                        TextinputAction: .next,
                        onEditingComplete: () {
                          if (_authType == AuthFormType.sign) {
                            FocusScope.of(
                              context,
                            ).requestFocus(_emailFocasNode);
                          }
                        },

                        textInputType: TextInputType.name,
                        hint: "Enter Your Name",
                        label: "Name",
                        controller: _name_controller,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return "Enter Your Name";
                        },
                      ),
                    const Gap(30),

                    CustomTextfield(
                      TextinputAction: .next,

                      focusNode: _emailFocasNode,
                      onEditingComplete: () =>
                          FocusScope.of(context).requestFocus(_passFocasNode),
                      textInputType: TextInputType.emailAddress,
                      hint: "Enter your email",
                      label: "Email",
                      controller: _email_controller,
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return "Enter Your Email";
                      },
                    ),
                    const Gap(30),
                    CustomTextfield(
                      TextinputAction: .next,

                      focusNode: _passFocasNode,
                      onEditingComplete: () => FocusScope.of(
                        context,
                      ).requestFocus(_consfirm_passFocasNode),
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
                        TextinputAction: .next,

                        onEditingComplete: () {
                          if (_authType == AuthFormType.sign) {
                            FocusScope.of(
                              context,
                            ).requestFocus(_consfirm_passFocasNode);
                          } else {
                            FocusScope.of(context).unfocus();
                          }
                        },
                        ispassword: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please confirm your password.";
                          }
                          ;
                          if (value != _password_controller.text) {
                            return "Passwords do not match.";
                          }
                          return null;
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
                            // Reset all form fields and clear validation errors
                            _formkey.currentState!.reset();
                            _email_controller.clear();
                            _name_controller.clear();
                            _password_controller.clear();
                            _confirm_password_controller.clear();
                            Navigator.of(
                              context,
                            ).pushNamed(AppRouts.ForgetPassPageRoute);
                          },
                        ),
                      ),
                    const Gap(40),
                    CustomBotton(
                      tittle: _authType == AuthFormType.login
                          ? "Login"
                          : "Sign in",
                      ontap: () {
                        if (_formkey.currentState!.validate()) {
                          Navigator.of(context).pushNamed(AppRouts.Root);
                        }
                        ;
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
                          // Reset all form fields and clear validation errors
                          _formkey.currentState!.reset();

                          /// clear all fields after login :sign
                          _email_controller.clear();
                          _password_controller.clear();
                          _confirm_password_controller.clear();
                          _name_controller.clear();
                          setState(() {
                            _authType = _authType == AuthFormType.login
                                ? AuthFormType.sign
                                : AuthFormType.login;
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
