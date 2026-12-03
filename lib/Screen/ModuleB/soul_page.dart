import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:module_a/globals.dart';
import 'util_b.dart';
import 'soul_result_page.dart';

class SoulPage extends StatefulWidget {
  const SoulPage({super.key});

  @override
  State<SoulPage> createState() => _SoulPageState();
}

class _SoulPageState extends State<SoulPage> {
  DateTime? birth;

  Future<void> pickBirth() async {
    DateTime? date = await showDialog<DateTime>(
      context: context,
      builder: (_) => const BirthDialog(),
    );
    if (date != null) {
      setState(() => birth = date);
    }
  }

  void find() {
    if (birth == null) {
      toast(context, '생년월일을 먼저 선택해주세요.');
      return;
    }
    if (moon < 10) {
      toast(context, '달이 부족해요. 달을 충전한 뒤 다시 시도해주세요.');
      return;
    }
    moon -= 10;
    saveMoon();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => SoulResultPage(birth: birth!)));
  }

  @override
  Widget build(BuildContext context) => Scaffold(body: Stack(children: [back(), content()]));

  Widget back() => Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [purple1, purple2]),
        ),
      );

  Widget bodyText() {
    const white = TextStyle(fontFamily: 'NotoSansKR', fontSize: 13, fontWeight: .w500, color: Colors.white, height: 2.35);
    const yellow = TextStyle(color: Color(0xffFFD400));
    return const Text.rich(
      TextSpan(style: white, children: [
        TextSpan(text: '소울 넘버', style: yellow),
        TextSpan(text: '는 생년월일의 숫자를 모두 더해\n얻는 최종적인 한 자리 숫자로,\n당신의 핵심적인 에너지와 삶의 테마를 나타냅니다.\n이 소울 넘버에 해당하는\n메이저 아르카나 타로 카드가 바로 '),
        TextSpan(text: '소울 카드', style: yellow),
        TextSpan(text: '이며,\n이는 당신의 타고난 성격, 기질,\n그리고 삶의 목적을 상징합니다.\n즉, 소울 넘버는 당신의 '),
        TextSpan(text: '영혼의 번호', style: yellow),
        TextSpan(text: '이고,\n소울 카드는 그 번호가 의미하는\n'),
        TextSpan(text: '영혼의 본질', style: yellow),
        TextSpan(text: '을 보여주는 상징인 셈입니다.'),
      ]),
      textAlign: .center,
    );
  }

  Widget birthBox() {
    String text = '생년월일을 선택해주세요';
    if (birth != null) {
      text = '${birth!.year}년 ${birth!.month}월 ${birth!.day}일';
    }
    return GestureDetector(
      behavior: .opaque,
      onTap: pickBirth,
      child: Container(
        width: 225,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(33),
          border: Border.all(color: Colors.white.withValues(alpha: 0.6), width: 0.6),
        ),
        child: Row(
          mainAxisAlignment: .center,
          children: [
            Text(text, style: TextStyle(fontFamily: 'NotoSansKR', fontSize: 14, fontWeight: .w500, color: Colors.white.withValues(alpha: birth == null ? 0.6 : 1))),
            const SizedBox(width: 12),
            Icon(Icons.chevron_right, size: 18, color: Colors.white.withValues(alpha: 0.6)),
          ],
        ),
      ),
    );
  }

  Widget findButton() {
    return GestureDetector(
      behavior: .opaque,
      onTap: find,
      child: Container(
        width: 284,
        height: 61,
        decoration: BoxDecoration(
          gradient: const LinearGradient(begin: .centerLeft, end: .centerRight, colors: [Color(0xff84667A), Color(0xff3C1463)]),
          borderRadius: BorderRadius.circular(33),
        ),
        child: Row(
          mainAxisAlignment: .center,
          children: [
            Image.asset('lib/assets/images/moon.png', width: 22, height: 22),
            const SizedBox(width: 8),
            const Text('달 10개로 소울카드 찾기', style: TextStyle(fontFamily: 'NanumMyeongjo', fontSize: 16, fontWeight: .w700, color: Colors.white)),
          ],
        ),
      ),
    );
  }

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
          child: Text('나의 생일로 알아보는 소울카드', textAlign: .center, style: TextStyle(fontFamily: 'NanumMyeongjo', fontSize: 17, fontWeight: .w700, color: Colors.white)),
        ),
        Positioned(top: 189, left: 0, right: 0, child: bodyText()),
        Positioned(top: 540, left: 0, right: 0, child: Center(child: birthBox())),
        Positioned(top: 643, left: 0, right: 0, child: Center(child: findButton())),
        Positioned(
          top: 725,
          left: 0,
          right: 0,
          child: Text(
            '소울카드에 사용되는 정보는\n카드 조합 용도 외에 사용되지 않습니다.',
            textAlign: .center,
            style: TextStyle(fontFamily: 'NotoSansKR', fontSize: 11.5, color: Colors.white.withValues(alpha: 0.5), height: 1.5),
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

class BirthDialog extends StatefulWidget {
  const BirthDialog({super.key});

  @override
  State<BirthDialog> createState() => _BirthDialogState();
}

class _BirthDialogState extends State<BirthDialog> {
  int y = 2000;
  int m = 1;
  int d = 1;
  String error = '';
  FixedExtentScrollController yc = FixedExtentScrollController(initialItem: 100);
  FixedExtentScrollController mc = FixedExtentScrollController(initialItem: 0);
  FixedExtentScrollController dc = FixedExtentScrollController(initialItem: 0);

  void select() {
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    int lastDay = DateTime(y, m + 1, 0).day;
    if (d > lastDay) {
      setState(() => error = '$y년 $m월은 $lastDay일까지만 있어요.');
      return;
    }
    DateTime date = DateTime(y, m, d);
    if (!date.isBefore(today)) {
      setState(() => error = '오늘 이전의 날짜만 선택할 수 있어요.');
      return;
    }
    Navigator.pop(context, date);
  }

  Widget wheel(FixedExtentScrollController c, int start, int end, int now, void Function(int) pick) {
    return SizedBox(
      width: 80,
      height: 150,
      child: ListWheelScrollView(
        controller: c,
        itemExtent: 50,
        physics: const FixedExtentScrollPhysics(),
        onSelectedItemChanged: (i) => setState(() {
          pick(start + i);
          error = '';
        }),
        children: [
          for (int v = start; v <= end; v++)
            Center(
              child: Text(
                v.toString().padLeft(2, '0'),
                style: TextStyle(fontFamily: 'NotoSansKR', fontSize: 22, fontWeight: .w500, color: Colors.white.withValues(alpha: v == now ? 1 : 0.35)),
              ),
            ),
        ],
      ),
    );
  }

  Widget button(String text, VoidCallback ontap) {
    return GestureDetector(
      behavior: .opaque,
      onTap: ontap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Text(text, style: const TextStyle(fontFamily: 'NotoSansKR', fontSize: 15, fontWeight: .w500, color: Colors.white)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 46),
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 22, 14, 8),
        decoration: BoxDecoration(
          gradient: const LinearGradient(begin: .topLeft, end: .bottomRight, colors: [Color(0xff4A1A78), Color(0xff2C0F4A)]),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,
          children: [
            const Text('생년월일 선택', style: TextStyle(fontFamily: 'NotoSansKR', fontSize: 18, fontWeight: .w500, color: Colors.white)),
            const SizedBox(height: 12),
            Divider(color: Colors.white.withValues(alpha: 0.2), height: 1),
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                wheel(yc, 1900, DateTime.now().year, y, (v) => y = v),
                wheel(mc, 1, 12, m, (v) => m = v),
                wheel(dc, 1, 31, d, (v) => d = v),
              ],
            ),
            Divider(color: Colors.white.withValues(alpha: 0.2), height: 1),
            Text(error, style: const TextStyle(fontSize: 12, color: Color(0xffFF9AA2))),
            Row(
              mainAxisAlignment: .end,
              children: [
                button('취소', () => Navigator.pop(context)),
                button('선택', select),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
