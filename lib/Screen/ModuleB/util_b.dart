import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:module_a/globals.dart';

const purple1 = Color(0xff3C1362);
const purple2 = Color(0xff260C3F);

Future<void> loadMoon() async {
  final p = await SharedPreferences.getInstance();
  moon = p.getInt('moon') ?? 10;
}

Future<void> saveMoon() async {
  final p = await SharedPreferences.getInstance();
  await p.setInt("moon", moon);
}

void toast(BuildContext context, String msg) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(msg, textAlign: .center),
        duration: const Duration(seconds: 2),
        behavior: .floating,
        backgroundColor: const Color(0xff1E0A33),
        margin: const EdgeInsets.fromLTRB(40, 0, 40, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
}

Widget cloud({double? top, double? bottom, required double left, required double w, bool flipY = false, bool flipX = false}) {
  return Positioned(
    top: top,
    bottom: bottom,
    left: left,
    child: Transform.flip(
      flipY: flipY,
      flipX: flipX,
      child: Image.asset('lib/assets/images/cloud.png', width: w),
    ),
  );
}
