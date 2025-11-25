import 'package:flutter/material.dart';

// ignore: must_be_immutable
class EcoButton extends StatefulWidget {
  String? title;
  bool isLoading;
  bool isLoginButton;
  VoidCallback? onPressed;
  EcoButton(
      {super.key,
      this.title,
      this.isLoading = false,
      this.isLoginButton = false,
      this.onPressed});

  @override
  State<EcoButton> createState() => _EcoButtonState();
}

class _EcoButtonState extends State<EcoButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPressed,
      // print(widget.onPressed);

      child: Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.symmetric(horizontal: 17, vertical: 7),
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 2),
          color: widget.isLoginButton ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Stack(
          children: [
            Visibility(
              visible: widget.isLoading ? false : true,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Center(
                  child: Text(
                    widget.title!,
                    // textAlign: TextAlign.center,
                    style: TextStyle(
                      color: widget.isLoginButton ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ),
            Visibility(
              visible: widget.isLoading,
              child: const Padding(
                  padding: EdgeInsets.all(18.0),
                  child: Center(child: CircularProgressIndicator())),
            ),
          ],
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class CustomButton extends StatefulWidget {
  Color buttonColor;
  String title;
  VoidCallback onTap;
  Color titleColor;
  CustomButton({
    super.key,
    required this.buttonColor,
    required this.titleColor,
    required this.onTap,
    required this.title,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: widget.buttonColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          widget.title,
          style: TextStyle(
            color: widget.titleColor,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
