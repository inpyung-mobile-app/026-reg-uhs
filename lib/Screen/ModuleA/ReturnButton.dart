import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Returnbutton extends StatelessWidget {
  final VoidCallback onTap;

  const Returnbutton({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Colors.white.withValues(alpha: 0.08),
        ),
        width: 101,
        height: 53,
        child: Padding(
          padding: EdgeInsets.only(left: 12, bottom: 2),
          child: Row(
            children: [
              Transform.flip(
                flipX: false,
                child: SvgPicture.asset(
                  'lib/assets/icons/arrow_back_ios_new_24dp_E3E3E3_FILL0_wght100_GRAD0_opsz24.svg',
                  width: 26,
                  height: 25,
                ),
              ),
              SizedBox(width: 4,),
              Text(
                '이전',
                style: TextStyle(
                  fontSize: 17.4,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}