import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';


class SoulResultPage extends StatefulWidget {
  final DateTime birth;
  const SoulResultPage({super.key, required this.birth});

  @override
  State<SoulResultPage> createState() => _SoulResultPageState();
}

class _SoulResultPageState extends State<SoulResultPage> {
  String name = '';
  String story = '';
  String image = '';
  bool showCard = false;
  bool moved = false;
  bool showStory = false;
  bool showClose = false;
  bool after = false;

  @override
  void initState() {
    super.initState();
    load();
    Future.delayed(const Duration(milliseconds: 200), () => setState(() => showCard = true));
    Future.delayed(const Duration(milliseconds: 1800), () => setState(() => moved = true));
    Future.delayed(const Duration(milliseconds: 2500), () => setState(() => showStory = true));
    Future.delayed(const Duration(milliseconds: 3000), () => setState(() => showClose = true));
    Future.delayed(const Duration(milliseconds: 1300), () {
      if (mounted) setState(() => after = true);
    });
  }


  int soulNumber() {
    int n = widget.birth.year + widget.birth.month + widget.birth.day;
    while (n > 9) {
      int sum = 0;
      while (n > 0) {
        sum += n % 10;
        n = n ~/ 10;
      }
      n = sum;
    }
    return n;
  }

  Future<void> load() async {
    int number = soulNumber();
    String text = await rootBundle.loadString('lib/assets/data/soul_cards_data.json');
    List list = jsonDecode(text);
    Map card = list[number - 1];
    setState(() {
      name = '${card['number']}번 ${card['name']}';
      story = card['storytelling'];
      image = card['image'];
    });
  }

  String fix(String t) {
    List words = t.split(' ');
    return words.map((w) => w.split('').join('\u2060')).join(' ');
  }

  Widget fade(bool show, Widget child) {
    return AnimatedOpacity(opacity: show ? 1 : 0, duration: const Duration(milliseconds: 600), child: child);
  }

  @override
  Widget build(BuildContext context) {
    if (name == '') {
      return const Scaffold(backgroundColor: Colors.black);
    }
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          AnimatedPositioned(
            duration: const Duration(milliseconds: 600),
            top: moved ? 55 : 72,
            left: moved ? 157 : 166,
            width: moved ? 57 : 61,
            height: moved ? 57 : 61,
            child: fade(showCard, Image.asset('lib/assets/images/graphic.png')),
          ),
          Positioned(
            top: 130,
            left: 0,
            right: 0,
            child: fade(showCard && !after, Text(name, textAlign: .center, style: const TextStyle(fontFamily: 'NanumMyeongjo', fontSize: 17.5, fontWeight: .w700, color: Colors.white))),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 1000),
            curve: Curves.easeOutCubic,
            top: after ? 49 : 270,
            left: after ? 35 : 87,
            width: after ? 109 : 218,
            height: after ? 158 : 311,
            child: fade(
              showCard,
              TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: after ? 2 * pi : 0),
                  duration: const Duration(milliseconds: 1000),
                  curve: Curves.easeOutCubic,
                  builder: (context, angle, child) => Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()..setEntry(3, 2, 0.001)..rotateY(angle),
                  child: child,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset('lib/assets/images/tarot_cards/$image', fit: .fill),
                ),
              ),
            ),
          ),
          Positioned(
            top: 100,
            left: 164,
            right: 10,
            child: fade(
              after,
              Text(
                '${widget.birth.year}년 ${widget.birth.month}월 ${widget.birth.day}일생,\n\n당신의 소울카드는\n\n$name 입니다.',
                style: const TextStyle(fontFamily: 'NanumMyeongjo', fontSize: 14.5, fontWeight: .w700, color: Colors.white, height: 1.45),
              ),
            ),
          ),
          Positioned(
            top: 275,
            left: 0,
            right: 0,
            child: fade(
              after,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 34),
                child: Text(
                  fix(story),
                  textAlign: .center,
                  style: const TextStyle(fontFamily: 'NanumMyeongjo', fontSize: 13.5, fontWeight: .w700, color: Colors.white, height: 1.95),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: fade(
              showClose,
              Center(
                child: GestureDetector(
                  behavior: .opaque,
                  onTap: () => Navigator.popUntil(context, (route) => route.isFirst),
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(shape: .circle, border: Border.all(color: Colors.white.withValues(alpha: 0.5), width: 0.6)),
                    child: const Icon(Icons.close, color: Colors.white, size: 26),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
