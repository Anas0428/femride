import 'package:femride/utils/styles.dart';
import 'package:flutter/material.dart';

class HomeCards extends StatelessWidget {
  final String? title;
  const HomeCards({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      width: double.infinity,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(colors: [
            Colors.blueAccent.withOpacity(0.8),
            Colors.redAccent.withOpacity(0.8),
          ])),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Text(
          title ?? "Title",
          style: TextStyleBold.boldStyle().copyWith(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
