import 'package:flutter/material.dart';
import 'package:module_a/Screen/ModuleA/time_picker.dart';
import 'dart:math' as math;
import 'package:module_a/globals.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:module_a/Screen/ModuleA/ReturnButton.dart';
import 'package:module_a/Screen/ModuleA/TextField.dart';
import 'gender_button.dart';
import 'progress_bar.dart';
import 'calendar.dart';
import 'package:module_a/Screen/ModuleA/unknown_button.dart';
import 'start_button.dart';
import 'confirm_page.dart';
import 'package:module_a/Screen/ModuleB/home_page.dart';

class ModuleA extends StatefulWidget {
  const ModuleA({super.key});

  @override
  State<ModuleA> createState() => _ModuleAState();
}

class _ModuleAState extends State<ModuleA> {

  String gender = '';
  String userName = "";
  int userAge = 0;
  String birthDate = '';
  String birthTime = '';
  bool fromConfirm = false;
  final fade = const Duration(milliseconds: 250);
  String two(int n) => n.toString().padLeft(2, '0');
  void next(int page) {
    setState(() {
      PageNumber = fromConfirm ? 6 : page;
      fromConfirm = false;
    });
  }


  bool showMoon = false;
  bool showCloud1 = false;
  bool showCloud2 = false;
  bool showCloud3 = false;
  bool showCloud4 = false;
  bool showCloud5 = false;
  bool showTitle = false;
  bool showGraphic = false;
  bool showButton = false;
  bool showText = false;

  void at(int ms, VoidCallback f) => Future.delayed(
        Duration(milliseconds: ms),
        () {
          if (mounted) setState(f);
        },
      );

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      at(200, () => showMoon = true);
      at(550, () {
        showCloud1 = true;
        showCloud2 = true;
        showCloud3 = true;
        showCloud4 = true;
        showCloud5 = true;
      });
      at(850, () => showTitle = true);
      at(1150, () => showGraphic = true);
      at(1400, () => showText = true);
      at(1650, () => showButton = true);
    });
  }

  Widget imageWidget(
      bool isVisible,
      int duration,
      double width,
      double height,
      String imagePath, {
        double? top,
        double? bottom,
        double? left,
        double? right,
        double angle = 0.0,
        bool flipX = false,
      }) {

    return AnimatedPositioned(
      duration: Duration(milliseconds: duration),
      curve: Curves.easeOut,
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: AnimatedOpacity(
        opacity: isVisible ? 1.0 : 0.0,
        duration: Duration(milliseconds: duration),
        child: Transform.rotate(
          angle: angle * (math.pi / 180),
          child: Transform.flip(
            flipX: flipX,
            child: Image.asset(
              imagePath,
              width: width,
              height: height,
            ),
          ),
        ),
      ),
    );
  }

  Widget content() {
    return switch (PageNumber) {
      1 => Stack(
        key: const ValueKey(1),
        children: [
          Positioned(
            top: 320.5,
            left: 0,
            right: 0,
            child: Center(
              child: Textfield(
                key: const ValueKey('name'),
                hint: '이름을 입력해주세요.',
                onValid: (name) {
                  userName = name;
                  next(2);
                },
              ),
            ),
          ),
        ],
      ),
      2 => Stack(
        key: const ValueKey(2),
        children: [
          Positioned(
            top: 320.5,
            left: 0,
            right: 0,
            child: Center(
              child: Textfield(
                key: const ValueKey('age'),
                hint: '나이를 입력해주세요.',
                isAge: true,
                onValid: (age) {
                  userAge = int.parse(age);
                  next(3);
                },
              ),
            ),
          ),
        ],
      ),
      3 => Stack(
        key: const ValueKey(3),
        children: [
          Positioned(
            top: 387,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: .center,
              children: [
                Gender_Button(
                  icon: 'lib/assets/icons/female_24dp_E3E3E3_FILL0_wght100_GRAD0_opsz24.svg',
                  onTap: () {
                    gender = 'female';
                    next(4);
                  },
                ),
                const SizedBox(width: 24),
                Gender_Button(
                  icon: 'lib/assets/icons/male_24dp_E3E3E3_FILL0_wght100_GRAD0_opsz24.svg',
                  onTap: () {
                    gender = 'male';
                    next(4);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      4 => Stack(
        key: const ValueKey(4),
        children: [
          Positioned(
            top: 305,
            left: 5,
            right: 0,
            child: Center(
              child: Calendar(
                age: userAge,
                onSelect: (date) {
                  birthDate = '${date.year}.${two(date.month)}.${two(date.day)}';
                  next(5);
                },
              ),
            ),
          ),
        ],
      ),
      5 => Stack(
        key: const ValueKey(5),
        children: [
          Positioned(
            top: 305,
            left: 0,
            right: 0,
            child: Center(
              child: TimePicker(
                onDone: (h, m, pm) {
                  birthTime = '${two(h % 12 + (pm ? 12 : 0))}:${two(m)}';
                  next(6);
                },
              ),
            ),
          ),
        ],
      ),
      6 => KeyedSubtree(
        key: const ValueKey(6),
        child: ConfirmPage(
          name: userName,
          age: userAge,
          gender: gender,
          birthDate: birthDate,
          birthTime: birthTime,
          onEdit: (page) => setState(() {
            fromConfirm = true;
            PageNumber = page;
          }),
          onStart: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage())),
        ),
      ),
      _ => SizedBox.shrink(key: ValueKey(PageNumber)),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xff3C1362), Color(0xff260C3F)],
              ),
            ),
          ),
          imageWidget(showMoon, 350, 144.6, 149, "lib/assets/images/moon.png",
              top: -11, left: 1.7),

          imageWidget(showCloud1, 300, 245, 245, "lib/assets/images/cloud.png",
              right: -21, bottom: 19),
          imageWidget(showCloud2, 300, 245, 245, "lib/assets/images/cloud.png",
              left: -36, bottom: 6, angle: 10),
          imageWidget(showCloud3, 300, 250, 250, "lib/assets/images/cloud.png",
              left: -21, bottom: -66, angle: 11),
          imageWidget(showCloud4, 300, 245, 245, "lib/assets/images/cloud.png",
              right: -84, bottom: -18),
          imageWidget(showCloud5, 300, 245, 245, "lib/assets/images/cloud.png",
              right: 5, bottom: -85),

          imageWidget(showTitle, 300, 209, 208, "lib/assets/images/Daily Tarot.png",
              right: 92, top: PageNumber == 0 ? 171 : 74),
          imageWidget(showGraphic, 250, 61, 61, "lib/assets/images/graphic.png",
              right: 164, top: PageNumber == 0 ? 292 : 194),

          Positioned(
            top: PageNumber == 0 ? 343.9 : PageNumber < 4 ? 246 : PageNumber >= 4 && PageNumber < 6 ? 246: 246,
            right: PageNumber == 0 ? 107.9 : PageNumber < 4 ? 118 : PageNumber >= 4 && PageNumber < 6 ? 92 : 64,
            child: AnimatedOpacity(
              opacity: showText ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 250),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 1200),
                reverseDuration: const Duration(milliseconds: 200),
                switchInCurve: const Interval(0.7, 1.0, curve: Curves.easeIn),
                child: Text(
                  switch (PageNumber) {
                    0 => '운명을 엿볼 시간이에요.',
                    1 => '이름을 입력해주세요.',
                    2 => '나이를 입력해주세요.',
                    3 => '성별을 선택해주세요.',
                    4 => '태어난 날짜를 입력해주세요.',
                    5 => '태어난 시간을 입력해주세요.',
                    _ => '입력한 정보가 맞는지 확인해주세요.',
                  },
                  key: ValueKey<int>(PageNumber),
                  style: const TextStyle(
                    fontFamily: 'NanumMyeongjo',
                    fontSize: 18.5,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: -1.1,
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 275,
            left: 100,
            child: IgnorePointer(
              ignoring: showButton == false,
              child: AnimatedOpacity(
                opacity: showButton ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: StartButton(
                  onTap: () {
                    setState(() {
                      showButton = false;
                      PageNumber = 1;
                    });
                  },
                ),
              ),
            ),
          ),

          Positioned.fill(
            child: AnimatedSwitcher(
              duration: fade,
              child: content(),
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: IgnorePointer(
              child: AnimatedOpacity(
                opacity: PageNumber >= 1 && PageNumber <= 5 ? 1.0 : 0.0,
                duration: fade,
                child: ProgressBar(step: PageNumber > 5 ? 5 : PageNumber),
              ),
            ),
          ),

          AnimatedPositioned(
            duration: fade,
            bottom: 60,
            left: PageNumber == 5 ? 52 : 147,
            child: IgnorePointer(
              ignoring: PageNumber < 1 || PageNumber > 5,
              child: AnimatedOpacity(
                opacity: PageNumber >= 1 && PageNumber <= 5 ? 1.0 : 0.0,
                duration: fade,
                child: Returnbutton(
                  onTap: () {
                    setState(() {
                      if (fromConfirm) {
                        fromConfirm = false;
                        PageNumber = 6;
                        return;
                      }
                      PageNumber--;
                      if (PageNumber == 0) {
                        showButton = true;
                      }
                    });
                  },
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 60,
            left: 167,
            child: IgnorePointer(
              ignoring: PageNumber != 5,
              child: AnimatedOpacity(
                opacity: PageNumber == 5 ? 1.0 : 0.0,
                duration: fade,
                child: UnknownButton(
                  onTap: () {
                    birthTime = '모름';
                    next(6);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
