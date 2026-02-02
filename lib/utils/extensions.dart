import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

import 'dimens.dart';

void printLog(dynamic message) {
  if (kDebugMode) {
    debugPrint(message);
  }
}

String randomId() {
  return const Uuid().v4();
}

Widget spacing({double height = 5, double width = 0}) {
  return SizedBox(height: height, width: width);
}

Decoration bottomSheetDecoration() {
  return BoxDecoration(color: backgroundColor, borderRadius: const BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)));
}

Decoration roundedCornersDecoration() {
  return const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(12)));
}

Decoration roundedCornersDecorationSecondary() {
  return BoxDecoration(color: cardColorSecondary, borderRadius: const BorderRadius.all(Radius.circular(12)));
}

Decoration roundedCornersDecorationError() {
  return BoxDecoration(color: cardColorError, borderRadius: const BorderRadius.all(Radius.circular(12)), border: Border.all(color: cardBorderColorError, width: 2));
}

void showSnackBar(BuildContext context, String? content) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(
      content ?? "",
      style: const TextStyle(color: Colors.white, fontSize: dimen18, fontWeight: FontWeight.bold),
    ),
    backgroundColor: primaryColor,
    duration: const Duration(seconds: 3),
  ));
}

void showSubmissionSheetSnackBar(BuildContext context, String? content) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(
      content ?? "",
      style: const TextStyle(color: Colors.white, fontSize: dimen18, fontWeight: FontWeight.bold),
    ),
    backgroundColor: primaryColor,
    showCloseIcon: true,
    duration: const Duration(seconds: 10),
  ));
}

String currentDateOrTime(String format) {
  DateTime now = DateTime.now();
  String formattedDate = DateFormat(format).format(now);
  return formattedDate;
}

String currentDateTimeWithoutMillis() {
  DateTime now = DateTime.now();
  // Format DateTime as 'yyyy-MM-dd HH:mm:ss'
  String formattedDate = DateFormat('yyyy-MM-dd HH:mm:ss').format(now);
  return formattedDate;
}

String dateFormat(String format, DateTime date) {
  return DateFormat(format).format(date);
}

bool isNumeric(String text) {
  final numericRegex = RegExp(r'^[0-9]+$');
  return numericRegex.hasMatch(text);
}

void showToast(String message) {
  Fluttertoast.showToast(msg: message);
}

Future<void> launchInAppBrowser(String url, BuildContext context) async {
  if (await canLaunchUrl(Uri.parse(url))) {
    await launchUrl(Uri.parse(url));
  } else {
    if (context.mounted) {
      showSnackBar(context, "Invalid url");
    }
  }
}

String randomProjectAccessId() {
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  final random = Random();
  final id = List.generate(6, (index) => chars[random.nextInt(chars.length)]).join();
  final shorId = id.substring(0, 5);
  final currentMillis = DateTime.now().microsecondsSinceEpoch.toString();
  return shorId + currentMillis;
}
