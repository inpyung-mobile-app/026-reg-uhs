import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Gender_Button extends StatelessWidget {
  const Gender_Button({super.key, required this.icon, required this.onTap});
  final String icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 79,
        height: 79,
        alignment: .center,
        decoration: BoxDecoration(
          borderRadius: .circular(17),
          border: .all(color: Colors.white.withValues(alpha: 0.6))
        ),
        child: SvgPicture.asset(icon, width: 52, height: 52,),
      ),
    );
  }
}
