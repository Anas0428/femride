import 'package:femride/widgets/ecobutton.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class EcoDialouge extends StatelessWidget {
  String? title;
  EcoDialouge({
    super.key,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("$title"),
      actions: [
        EcoButton(
          isLoginButton: true,
          title: 'close',
          onPressed: () {
            Navigator.of(context).pop();
          },
        )
      ],
    );
  }
}
