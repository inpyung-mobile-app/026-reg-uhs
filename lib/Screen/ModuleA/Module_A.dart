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

class ModuleA extends StatefulWidget {
  const ModuleA({super.key});

  @override
  State<ModuleA> createState() => _ModuleAState();
}

class _ModuleAState extends State<ModuleA> {

  String gender = '';
  String userName = "";
  int userAge = 0;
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

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 100),
            () => setState(() => showMoon = true));
    Future.delayed(const Duration(milliseconds: 300),
            () => setState(() => showCloud1 = true));
    Future.delayed(const Duration(milliseconds: 400),
            () => setState(() => showCloud2 = true));
    Future.delayed(const Duration(milliseconds: 500),
            () => setState(() => showCloud3 = true));
    Future.delayed(const Duration(milliseconds: 600),
            () => setState(() => showCloud4 = true));
    Future.delayed(const Duration(milliseconds: 700),
            () => setState(() => showCloud5 = true));
    Future.delayed(const Duration(milliseconds: 900),
            () => setState(() => showTitle = true));
    Future.delayed(const Duration(milliseconds: 1100),
            () => setState(() => showGraphic = true));
    Future.delayed(const Duration(milliseconds: 1200),
            () => setState(() => showText = true));
    Future.delayed(const Duration(milliseconds: 1400),
            () => setState(() => showButton = true));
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
          imageWidget(showMoon, 700, 144.6, 149, "lib/assets/images/moon.png",
              top: -11, left: 1.7),

          imageWidget(showCloud1, 600, 245, 245, "lib/assets/images/cloud.png",
              right: -21, bottom: 19),
          imageWidget(showCloud2, 600, 245, 245, "lib/assets/images/cloud.png",
              left: -36, bottom: 6, angle: 10),
          imageWidget(showCloud3, 600, 250, 250, "lib/assets/images/cloud.png",
              left: -21, bottom: -66, angle: 11),
          imageWidget(showCloud4, 600, 245, 245, "lib/assets/images/cloud.png",
              right: -84, bottom: -18),
          imageWidget(showCloud5, 600, 245, 245, "lib/assets/images/cloud.png",
              right: 5, bottom: -85),

          imageWidget(showTitle, 500, 209, 208, "lib/assets/images/Daily Tarot.png",
              right: 92, top: PageNumber == 0 ? 171 : 74),
          imageWidget(showGraphic, 500, 61, 61, "lib/assets/images/graphic.png",
              right: 164, top: PageNumber == 0 ? 292 : 194),

          Positioned(
            top: PageNumber == 0 ? 343.9 : PageNumber < 4 ? 246 : PageNumber >= 4 && PageNumber < 6 ? 246: 246,
            right: PageNumber == 0 ? 107.9 : PageNumber < 4 ? 118 : PageNumber >= 4 && PageNumber < 6 ? 92 : 64,
            child: AnimatedOpacity(
              opacity: showText ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 500),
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
                duration: const Duration(milliseconds: 500),
                child: GestureDetector(
                onTap: () {
                  setState(() {
                    showButton = false;
                    PageNumber = 1;
                  });
                },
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
                                fontFamily:'NanumMyeongjo',
                                fontSize: 17.8,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: -0.5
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
                        )
                      ],
                    ),
                  )
                ),
              ),
            ),
          ),
          if (PageNumber > 0 && PageNumber < 6) //돌아가기 버튼
            Positioned(
              bottom: 60,
              left: PageNumber == 5 ? 52 : 147,
              child: Returnbutton(
                onTap: () {
                  setState(() {
                    PageNumber--;
                    if (PageNumber == 0) {
                      showButton = true;
                    }
                  });
                },
              ),
            ),
          if (PageNumber == 5) //잘 모르겠어요 버튼
            Positioned(
              bottom: 60,
              left: 167,
              child: UnknownButton(
                onTap: () => setState(() => PageNumber = 6),
              ),
            ),
          if (PageNumber == 1) //이름 입력
            Positioned(
              top: 320.5,
              left: 0,
              right: 0,
              child: Center(
                child: Textfield(
                  key: const ValueKey('name'),
                  hint: '이름을 입력해주세요.',
                  onValid: (name) {
                    setState(() {
                      userName = name;
                      PageNumber = 2;
                    });
                  },
                ),
              ),
            ),
          if (PageNumber == 2) //나이 입력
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
                    setState(() {
                      userAge = int.parse(age);
                      PageNumber = 3;
                    });
                  },
                ),
              ),
            ),
          if (PageNumber == 3) //성별 버튼
            Positioned(
              top: 387,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: .center,
                children: [
                  Gender_Button(
                    icon: 'lib/assets/icons/female_24dp_E3E3E3_FILL0_wght100_GRAD0_opsz24.svg',
                    onTap: () => setState(() {
                      gender = 'female';
                      PageNumber = 4;
                    }),
                  ),
                  const SizedBox(width: 24),
                  Gender_Button(
                    icon: 'lib/assets/icons/male_24dp_E3E3E3_FILL0_wght100_GRAD0_opsz24.svg',
                    onTap: () => setState(() {
                      gender = 'male';
                      PageNumber = 4;
                    }),
                  ),
                ],
              ),
            ),
          if (PageNumber == 4) //달력
            Positioned(
              top: 305,
              left: 5,
              right: 0,
              child: Center(
                child: Calendar(age: userAge, onSelect: (date) => setState(() => PageNumber = 5))
              ),
            ),
          if (PageNumber == 5) //시계
            const Positioned(
              top: 305, left: 0, right: 0,
              child:Center(
                child: TimePicker(),
              ),
            ),
          if (PageNumber >= 1 && PageNumber <= 5) //진행도
            Positioned(
              key: const ValueKey('progress'),
              left: 0,
              right: 0,
              bottom: 0,
              child: ProgressBar(step: PageNumber),
            ),
        ],
      ),
    );
  }
}
