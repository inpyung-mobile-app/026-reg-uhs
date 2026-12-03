import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'util_b.dart';
import 'moon_page.dart';
import 'soul_page.dart';
import 'package:module_a/globals.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  Widget title(String text, double top) {
    return Positioned(
      left: 17.5,
      top: top,
      child: Text(
        text,
        style: const TextStyle(fontFamily: 'NanumMyeongjo', fontSize: 20, fontWeight: .w700, color: Colors.white),
      ),
    );
  }

  Widget box(double w, double h, String img, Widget text, VoidCallback ontap) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        width: w,
        height: h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(17),
          boxShadow: [BoxShadow(color: Colors.white.withValues(alpha: 0.12), blurRadius: 10)],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(17),
          child: Stack(fit: .expand, children: [Image.asset(img, fit: .cover), text]),
        ),
      ),
    );
  }

  Widget caption(String t, String d) {
    return Positioned(
      left: 13,
      bottom: 18,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(t, style: const TextStyle(fontFamily: 'NotoSansKR', fontSize: 18.5, fontWeight: .w700, color: Colors.white)),
          Text(d, style: const TextStyle(fontFamily: 'NotoSansKR', fontSize: 12.5, fontWeight: .w500, color: Colors.white, height: 1.3)),
        ],
      ),
    );
  }

  void openWiki() {
    launchUrl(Uri.parse('https://ko.wikipedia.org/wiki/타로'), mode: .externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          back(),
          SingleChildScrollView(
            child: SizedBox(height: 1063, child: content(context)),
          ),
        ],
      ),
    );
  }

  Widget back() => Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [purple1, purple2]),
        ),
      );

  Widget content(BuildContext context) {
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
        Positioned(top: 14, left: 92, child: Image.asset('lib/assets/images/Daily Tarot.png', width: 209, height: 208)),
        Positioned(top: 132, left: 166, child: Image.asset('lib/assets/images/graphic.png', width: 61, height: 61)),
        moonCount(context),
        title('Daily Tarot Soul Card', 202),
        Positioned(left: 17.5, top: 247, child: soulCard()),
        title('Daily Tarot List', 426),
        Positioned(left: 0, right: 0, top: 469.5, height: 205, child: tarotList(context)),
        title('Daily Master', 708),
        Positioned(left: 17.5, top: 751, child: master()),
      ],
    );
  }

  Widget moonCount(BuildContext context) {
    return Positioned(
      top: 20,
      right: 14,
      child: GestureDetector(
        behavior: .opaque,
        onTap: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => const MoonPage()));
          setState(() {});
        },
        child: Container(
          padding: const EdgeInsets.only(left: 20, bottom: 40),
          child: Row(
            children: [
              Image.asset('lib/assets/images/moon.png', width: 36, height: 36),
              Text('$moon', style: const TextStyle(fontFamily: 'NotoSansKR', fontSize: 15, fontWeight: .w700, color: Colors.white)),
            ],
          )
        ),
      ),
    );
  }

  Widget soulCard() {
    return box(
      357,
      141,
      'lib/assets/images/daily_tarot_soul_card.png',
      const Positioned(
        right: 34,
        bottom: 22,
        child: Column(
          crossAxisAlignment: .end,
          children: [
            Text('Soul Card', style: TextStyle(fontFamily: 'NanumMyeongjo', fontSize: 20, fontWeight: .w700, color: Colors.white)),
            Text(
              '운명적인 나만의 데일리 카드!\n매일 하루를 카운셀링 받으세요.',
              textAlign: .right,
              style: TextStyle(fontFamily: 'NotoSansKR', fontSize: 12, fontWeight: .w500, color: Colors.white, height: 1.35),
            ),
          ],
        ),
      ),
      () async {
        await Navigator.push(context, MaterialPageRoute(builder: (_) => const SoulPage()));
        setState(() {});
      },
    );
  }

  Widget tarotList(BuildContext context) {
    return ListView(
      scrollDirection: .horizontal,
      padding: const EdgeInsets.only(left: 17.5, right: 17.5),
      children: [
        box(205, 205, 'lib/assets/images/love_tarot.png', caption('인연 타로', '지금은 힘들지만 그래도,\n그 사람과 인연이 될 수 있을까?'), () => toast(context, '아직 준비 중이에요. 조금만 기다려 주세요.')),
        const SizedBox(width: 13),
        box(205, 205, 'lib/assets/images/fruit_tarot.png', caption('열매 타로', '지금 생각하고 있는 일은\n어떤 결과로 이어질까?'), () => toast(context, '아직 준비 중이에요. 조금만 기다려 주세요.')),
      ],
    );
  }

  Widget master() {
    return box(
      357,
      218,
      'lib/assets/images/daily_master.png',
      const Positioned(
        left: 22,
        top: 22,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text('당신만을 위한 상담', style: TextStyle(fontFamily: 'NanumMyeongjo', fontSize: 20, fontWeight: .w700, color: Colors.white)),
            SizedBox(height: 4),
            Text(
              '당신을 위해 모인 \'데일리마스터\'와\n직접 이야기를 나누어 보세요.',
              style: TextStyle(fontFamily: 'NanumMyeongjo', fontSize: 15, color: Colors.white, height: 1.3),
            ),
          ],
        ),
      ),
      openWiki,
    );
  }
}
