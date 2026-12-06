import 'package:e_commerce_app/views/screens/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomTextfield extends StatefulWidget {
  const CustomTextfield({
    super.key,
    required this.hint,
    required this.label,
    required this.controller,
    this.ispassword = false, this.textInputType, this.validator,
  });

  final String hint;
  final String label;
  final TextEditingController controller;
  final bool ispassword;
  final TextInputType? textInputType;
  final String? Function(String?)? validator;

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  bool isObscure = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: Colors.black,


      keyboardType:widget.textInputType,
      obscureText: widget.ispassword&&isObscure,
      controller: widget.controller,
        /// if not use val in auth_page
      /// return function
        validator: widget.validator ?? (value) {
          if (value == null || value.isEmpty) {
            return ' ${widget.hint}.';
          }

          return null;
        },



      decoration: InputDecoration(
        suffixIcon: widget.ispassword
            ? IconButton(
          onPressed: () {
            setState(() {
              isObscure = !isObscure;
            });
          },
          icon: Icon(
            isObscure ? Icons.visibility_off : Icons.visibility,
          ),
        )
            : null,
        hintText: widget.hint,
        label: CustomText(tittle: widget.label, font: 12, fontWeight: .normal, color: Colors.black),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.black87)
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}