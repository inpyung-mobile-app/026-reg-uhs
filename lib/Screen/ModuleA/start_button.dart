import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StartButton extends StatelessWidget {
  final VoidCallback onTap;

  const StartButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: .topLeft,
            end: .bottomCenter,
            colors: [Color(0xff84667A), Color(0xff3C1463)],
            stops: [0.1, 0.8],
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x993E244F),
              blurRadius: 15,
              offset: Offset(0, 8),
            ),
          ],
          borderRadius: BorderRadius.circular(33),
        ),
        width: 195,
        height: 63,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsetsGeometry.only(left: 7),
              child: Text(
                '시작하기',
                style: TextStyle(
                  fontFamily: 'NanumMyeongjo',
                  fontSize: 17.8,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            SizedBox(width: 4),
            Transform.flip(
              flipX: true,
              child: SvgPicture.asset(
                'lib/assets/icons/arrow_back_ios_new_24dp_E3E3E3_FILL0_wght100_GRAD0_opsz24.svg',
                width: 27,
                height: 27,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
