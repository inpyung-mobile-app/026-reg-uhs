import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'start_button.dart';

class ConfirmPage extends StatelessWidget {

  final String name;
  final int age;
  final String gender;
  final String birthDate;
  final String birthTime;
  final void Function(int page) onEdit;
  final VoidCallback onStart;

  const ConfirmPage({
    super.key,
    required this.name,
    required this.age,
    required this.gender,
    required this.birthDate,
    required this.birthTime,
    required this.onEdit,
    required this.onStart,
  });

  Widget box(String text, double width, int page) {
    return GestureDetector(
      behavior: .opaque,
      onTap: () => onEdit(page),
      child: Container(
        width: width,
        height: 52,
        alignment: .centerLeft,
        padding: const EdgeInsets.only(left: 26),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(33),
          border: Border.all(color: Colors.white.withValues(alpha: 0.6), width: 0.6),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white),
        ),
      ),
    );
  }

  Widget genderBox() {
    return GestureDetector(
      behavior: .opaque,
      onTap: () => onEdit(3),
      child: Container(
        width: 52,
        height: 52,
        alignment: .center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.6), width: 0.6),
        ),
        child: SvgPicture.asset(
          gender == 'male'
              ? 'lib/assets/icons/male_24dp_E3E3E3_FILL0_wght100_GRAD0_opsz24.svg'
              : 'lib/assets/icons/female_24dp_E3E3E3_FILL0_wght100_GRAD0_opsz24.svg',
          width: 30,
          height: 30,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 324,
          left: 0,
          right: 0,
          child: Column(
            children: [
              box('이름 : $name', 283, 1),
              const SizedBox(height: 13),
              Row(
                mainAxisAlignment: .center,
                children: [
                  box('나이 : $age세', 218, 2),
                  const SizedBox(width: 13),
                  genderBox(),
                ],
              ),
              const SizedBox(height: 13),
              box('생일 : $birthDate', 283, 4),
              const SizedBox(height: 13),
              box('태어난 시간 : $birthTime', 283, 5),
            ],
          ),
        ),
        Positioned(
          bottom: 164,
          left: 0,
          right: 0,
          child: Center(child: StartButton(onTap: onStart)),
        ),
      ],
    );
  }
}
