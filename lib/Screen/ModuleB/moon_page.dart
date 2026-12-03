import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:module_a/globals.dart';
import 'util_b.dart';

class MoonPage extends StatefulWidget {
  const MoonPage({super.key});

  @override
  State<MoonPage> createState() => _MoonPageState();
}

class _MoonPageState extends State<MoonPage> {

  Widget moons(int n) {
    return SizedBox(
      width: 46,
      height: 46,
      child: Stack(
        clipBehavior: .none,
        children: [
          Positioned(left: 0, bottom: 0, child: Image.asset('lib/assets/images/moon.png', width: 46, height: 46)),
          if (n >= 75) Positioned(right: -8, top: -6, child: Image.asset('lib/assets/images/moon.png', width: 30, height: 30)),
          if (n >= 200) Positioned(right: 0, bottom: 0, child: Container(width: 5, height: 5, decoration: const BoxDecoration(color: Color(0xffFFD400), shape: .circle))),
        ],
      ),
    );
  }

  Widget item(int n, String sale, String price, bool last) {
    return GestureDetector(
      behavior: .opaque,
      onTap: () {
        moon += n;
        saveMoon();
        setState(() {});
        toast(context, '달 $n개 구매가 완료되었어요.');
      },
      child: Container(
        height: 63.3,
        margin: const EdgeInsets.symmetric(horizontal: 17.5),
        padding: const EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          border: last ? null : Border(bottom: BorderSide(color: Colors.white.withValues(alpha: 0.2), width: 0.6)),
        ),
        child: Row(
          children: [
            moons(n),
            const SizedBox(width: 17),
            Expanded(
              child: Column(
                mainAxisAlignment: .center,
                crossAxisAlignment: .start,
                children: [
                  Text('달 $n개', style: const TextStyle(fontFamily: 'NotoSansKR', fontSize: 17.5, fontWeight: .w500, color: Colors.white)),
                  Text(sale, style: const TextStyle(fontFamily: 'NotoSansKR', fontSize: 12, fontWeight: .w700, color: Color(0xffFFD400))),
                ],
              ),
            ),
            Text(price, style: const TextStyle(fontFamily: 'NotoSansKR', fontSize: 17.5, fontWeight: .w500, color: Colors.white)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(body: Stack(children: [back(), content()]));

  Widget back() => Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [purple1, purple2]),
        ),
      );

  Widget content() {
    return Stack(
      children: [
        cloud(bottom: 10, left: 190, w: 270),
        cloud(bottom: 18, left: -50, w: 250),
        cloud(bottom: -5, left: 290, w: 230),
        cloud(bottom: -55, left: -15, w: 240, flipX: true),
        cloud(bottom: -60, left: 180, w: 210),
        cloud(top: 30, left: 190, w: 270, flipY: true),
        cloud(top: 38, left: -50, w: 250, flipY: true),
        cloud(top: 15, left: 290, w: 230, flipY: true),
        cloud(top: -15, left: -15, w: 240, flipY: true, flipX: true),
        cloud(top: -20, left: 180, w: 210, flipY: true),
        Positioned(top: 72, left: 166, child: Image.asset('lib/assets/images/graphic.png', width: 61, height: 61)),
        const Positioned(
          top: 126,
          left: 0,
          right: 0,
          child: Text('달 충전', textAlign: .center, style: TextStyle(fontFamily: 'NanumMyeongjo', fontSize: 19, fontWeight: .w700, color: Colors.white)),
        ),
        const Positioned(
          top: 183,
          left: 0,
          right: 0,
          child: Text('현재 보유중인 달', textAlign: .center, style: TextStyle(fontFamily: 'NotoSansKR', fontSize: 16, fontWeight: .w500, color: Colors.white)),
        ),
        Positioned(
          top: 212,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: .center,
            children: [
              Image.asset('lib/assets/images/moon.png', width: 36, height: 36),
              const SizedBox(width: 3),
              Text('$moon', style: const TextStyle(fontFamily: 'NotoSansKR', fontSize: 22, fontWeight: .w700, color: Colors.white)),
            ],
          ),
        ),
        Positioned(
          top: 264,
          left: 0,
          right: 0,
          child: Column(
            children: [
              item(25, '약 750원 할인', '5,500원', false),
              item(50, '약 2,600원 할인', '9,900원', false),
              item(75, '약 4,750원 할인', '14,000원', false),
              item(100, '약 8,000원 할인', '17,000원', false),
              item(200, '약 17,000원 할인', '33,000원', false),
              item(350, '약 32,500원 할인', '55,000원', true),
            ],
          ),
        ),
        Positioned(
          top: 8,
          left: 5,
          child: GestureDetector(
            behavior: .opaque,
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 50,
              height: 90,
              padding: const EdgeInsets.only(top: 10),
              alignment: Alignment.topCenter,
              child: SvgPicture.asset('lib/assets/icons/arrow_back_ios_new_24dp_E3E3E3_FILL0_wght100_GRAD0_opsz24.svg', width: 30, height: 30),
            ),
          ),
        ),
      ],
    );
  }
}
