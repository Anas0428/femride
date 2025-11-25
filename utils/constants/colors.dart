import 'package:flutter/material.dart';

class AppColors {
  static const appThemeColor = Color(0xff7469B6);

  static const greyColor = Color(0xffCECECE);
  static const whiteColor = Color.fromARGB(255, 255, 255, 255);
  static const secondaryColor = Color(0xff433878);
  static const blackColor = Color(0xff1F1F1F);
  static const Color whitegrey = Color(0xffC3C2C2);
  static const Color grey = Color(0xff918F8F);
  static const Color greychat = Color(0xffE8E8E8);
  static const Color genderTextColor = Color(0xffA6A6A6);
  static const Color border = Color(0xffC4C4C4);
}

double selectedMiles = 0.0;
double selectedMilesOfPropertyManager = 0.0;

String mostLiked = '';
String topViewed = '';
String byDate = '';

String filterBy = '';
String filterPropertyMangers = '';

// int topViewed = 0;

bool ascendingOrder = false;

List<String> items = [
  "Most Liked",
  "Most Viewed",
  "Day",
];

List<String> propertyManagerFiltersList = [
  "Top Rated",
  "Most Rated",
  "Remove ❌"
];
// bool decendingOrder = false;
