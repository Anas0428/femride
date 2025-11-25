import 'package:femride/utils/constants/colors.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class EcoTextField extends StatefulWidget {
  String? hintText;
  TextEditingController? controller;
  String? Function(String?)? validate;
  Widget? icon;
  bool isPassedword;
  bool check;
  FocusNode? focusNode;
  TextInputAction? textInputAction;
  int? maxLines;
  EcoTextField(
      {super.key,
      this.hintText,
      this.controller,
      this.validate,
      this.icon,
      this.check = false,
      this.isPassedword = false,
      this.focusNode,
      this.textInputAction,
      this.maxLines});

  @override
  State<EcoTextField> createState() => _EcoTextFieldState();
}

class _EcoTextFieldState extends State<EcoTextField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 17, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextFormField(
        // maxLines: widget.maxLines == 1 ? 1 : widget.maxLines,
        validator: widget.validate,
        controller: widget.controller,
        // obscureText: widget.isPassedword == false ? false : widget.isPassedword,
        focusNode: widget.focusNode,
        textInputAction: widget.textInputAction,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: widget.hintText ?? "hintText...",
          suffixIcon: widget.icon,
          contentPadding: const EdgeInsets.all(14),
        ),
      ),
    );
  }
}
