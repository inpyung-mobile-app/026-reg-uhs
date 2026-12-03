import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class UnknownButton extends StatelessWidget {
  // 누르면 실행할 일
  final VoidCallback onTap;

  const UnknownButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // 누르면 onTap이 실행되는 영역
    return GestureDetector(
      onTap: onTap,
      // 크기와 배경을 정하는 상자
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Colors.white.withValues(alpha: 0.08),
        ),
        width: 174,
        height: 53,
        // 글자와 화살표를 가로로 놓는 위젯
        child: Row(
          mainAxisAlignment: .center,
          children: [
            // 버튼 글자
            const Text(
              '잘 모르겠어요',
              style: TextStyle(
                fontSize: 17.4,
                color: Colors.white,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(width: 4),
            // 왼쪽 화살표를 좌우로 뒤집어 오른쪽으로 만드는 위젯
            Transform.flip(
              flipX: true,
              // flutter_svg로 svg 그림을 보여주는 위젯
              child: SvgPicture.asset(
                'lib/assets/icons/arrow_back_ios_new_24dp_E3E3E3_FILL0_wght100_GRAD0_opsz24.svg',
                width: 26,
                height: 25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}