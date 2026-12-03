import 'package:flutter/material.dart';

class Calendar extends StatefulWidget {
  final int age;
  final void Function(DateTime date) onSelect;

  const Calendar({super.key, required this.age, required this.onSelect});

  @override
  State<Calendar> createState() => _CalendarState();
}

class _CalendarState extends State<Calendar> {

  final now = DateTime.now();
  late int year = now.year;
  late int month = now.month;
  bool yearPicked = false;
  bool monthPicked = false;
  int step = 0;
  String message = '';

  int ageOf(DateTime date) => now.year - date.year + 1;

  void selectDate(DateTime date) {
    if (!yearPicked) {
      setState(() => message = '년도부터 선택해주세요.');
      return;
    }
    if (!monthPicked) {
      setState(() => message = '월부터 선택해주세요.');
      return;
    }
    if (ageOf(date) != widget.age) {
      setState(() => message = '입력하신 나이(${widget.age}세)와 생일이 맞지 않아요. 날짜를 다시 선택해주세요.');
      return;
    }
    widget.onSelect(date);
  }

  void pickYear(int y) {
    setState(() {
      year = y;
      yearPicked = true;
      if (y == now.year && month > now.month) {
        month = now.month;
        monthPicked = false;
      }
      step = 0;
      message = '';
    });
  }

  void pickMonth(int m) {
    setState(() {
      month = m;
      monthPicked = true;
      step = 0;
      message = '';
    });
  }

  Widget part(String text, int target) {
    return GestureDetector(
      onTap: () => setState(() => step = step == target ? 0 : target),
      child: Text(
        text,
        style: const TextStyle(
            fontFamily: 'NanumMyeongjo',
            fontWeight: FontWeight.w700,
            fontSize: 27,
            color: Colors.white),
      ),
    );
  }

  Widget strip(List<int> numbers, void Function(int n) onPick) {
    return Container(
      width: 56,
      height: 192,
      decoration: BoxDecoration(color: const Color(0xff3C1463), borderRadius: .circular(8)),
      child: ListView(
        padding: .zero,
        itemExtent: 32,
        children: [
          for (final n in numbers)
            GestureDetector(
              behavior: .opaque,
              onTap: () => onPick(n),
              child: Center(
                child: Text(
                  '$n',
                  style: const TextStyle(fontFamily: 'NanumMyeongjo', fontSize: 15, fontWeight: .bold, color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget dayCell(DateTime date) {
    final dim = date.month != month || date.isAfter(now);
    return GestureDetector(
      behavior: .opaque,
      onTap: dim || step != 0 ? null : () => selectDate(date),
      child: Center(
        child: Text(
          '${date.day}',
          style: TextStyle(
            fontFamily: 'NanumMyeongjo',
            fontSize: 16,
            color: Colors.white.withValues(alpha: dim ? 0.3 : 1),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final blank = DateTime(year, month, 1).weekday % 7;
    final last = DateTime(year, month + 1, 0).day;
    final count = ((blank + last) / 7).ceil() * 7;
    return SizedBox(
      width: 321,
      child: Stack(
        children: [
          Column(
            mainAxisSize: .min,
            children: [
              Row(
                mainAxisAlignment: .center,
                children: [
                  part('$year', 1),
                  const Text('.', style: TextStyle(fontFamily: 'NanumMyeongjo', fontSize: 24, color: Colors.white)),
                  part('$month', 2),
                ],
              ),
              SizedBox(
                height: message.isEmpty ? 7 : 32,
                child: Center(
                  child: Text(
                    message,
                    textAlign: .center,
                    style: const TextStyle(fontSize: 12, color: Color(0xffFF9AA2)),
                  ),
                ),
              ),
              GridView.count(
                crossAxisCount: 7,
                childAspectRatio: 42 / 48,
                shrinkWrap: true,
                padding: .zero,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (int i = 0; i < count; i++) dayCell(DateTime(year, month, 1 - blank + i)),
                ],
              ),
            ],
          ),
          if (step != 0)
            Positioned(
              top: 40,
              left: 0,
              right: 0,
              child: Center(
                child: step == 1
                    ? strip([for (int i = now.year; i >= 1900; i--) i], pickYear)
                    : strip([for (int i = 1; i <= (year == now.year ? now.month : 12); i++) i], pickMonth),
              ),
            ),
        ],
      ),
    );
  }
}