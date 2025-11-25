import 'package:femride/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool? password;
  final bool? num;
  const CustomTextField(
      {super.key,
      required this.controller,
      required this.hint,
      this.password,
      this.num});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: num != null ? TextInputType.number : TextInputType.text,
      obscureText: password == null ? false : true,
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        hintText: hint,
        labelText: hint,
      ),
      validator: (value) {
        if (value.toString().isEmpty) {
          return 'Please enter $hint';
        } else {
          return null;
        }
      },
    );
  }
}

Widget textField(
    {text,
    TextEditingController? controller,
    Function? validator,
    TextInputType inputType = TextInputType.text}) {
  return Container(
    height: 48,
    margin: EdgeInsets.only(bottom: Get.height * 0.02),
    child: TextFormField(
      keyboardType: inputType,
      controller: controller,
      validator: (input) => validator!(input),
      decoration: InputDecoration(
          fillColor: AppColors.whiteColor,
          filled: true,
          hintText: text,
          errorStyle: const TextStyle(fontSize: 0),
          contentPadding: const EdgeInsets.only(top: 10, left: 10),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0))),
    ),
  );
}

Widget myTextField(
    {text,
    Widget? icon,
    bool,
    TextEditingController? controller,
    Function? validator}) {
  return SizedBox(
    height: 55,
    child: TextFormField(
      validator: (input) => validator!(input),
      obscureText: bool,
      controller: controller,
      decoration: InputDecoration(
          // contentPadding: const EdgeInsets.only(top: 5),
          errorStyle: const TextStyle(fontSize: 0),
          fillColor: AppColors.whiteColor,
          filled: true,
          hintStyle: const TextStyle(
            color: Colors.grey,
          ),
          hintText: text,
          prefixIcon: icon!,
          // Image.asset(

          //   cacheHeight: 20,
          // ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0))),
    ),
  );
}

class PickerTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final Function onpress;
  const PickerTextField(
      {super.key,
      required this.controller,
      required this.hint,
      required this.onpress});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: () {
        onpress();
      },
      controller: controller,
      readOnly: true,
      decoration: InputDecoration(
          suffixIcon: const Icon(Icons.arrow_drop_down),
          hintText: hint,
          labelText: hint),
      validator: (value) {
        if (value.toString().isEmpty) {
          return 'Please enter $hint';
        } else {
          return null;
        }
      },
    );
  }
}

class OptionalTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  const OptionalTextField(
      {super.key, required this.controller, required this.hint});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
        controller: controller,
        decoration: InputDecoration(
            hintText: hint,
            labelText: hint,
            border: const OutlineInputBorder()));
  }
}

class MultiLineTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  const MultiLineTextField(
      {super.key, required this.controller, required this.hint});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: 6,
      controller: controller,
      decoration: InputDecoration(
          alignLabelWithHint: true,
          hintText: hint,
          labelText: hint,
          border: const OutlineInputBorder()),
      validator: (value) {
        if (value.toString().isEmpty) {
          return 'Please $hint';
        } else {
          return null;
        }
      },
    );
  }
}

Widget textWidget(
    {required String text,
    double fontSize = 12,
    FontWeight fontWeight = FontWeight.normal,
    Color color = Colors.black}) {
  return Text(
    text,
    style: TextStyle(fontSize: fontSize, fontWeight: fontWeight, color: color),
  );
}

Widget myText({text, style, textAlign}) {
  return Text(
    text,
    style: style,
    textAlign: textAlign,
    overflow: TextOverflow.ellipsis,
  );
}
