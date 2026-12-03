import 'dart:math' as math;
import 'package:flutter/material.dart';

class TimePicker extends StatefulWidget {
  final void Function(int hour, int minute, bool pm) onDone;
  const TimePicker({super.key, required this.onDone});

  @override
  State<TimePicker> createState() => _TimePickerState();
}

class _TimePickerState extends State<TimePicker> {
  bool pickHour = true;
  int hour = 9;
  int minute = 0;
  int get selected => mode == 0 ? hour % 12 : minute ~/ 5;
  int mode = 0;
  bool pm = true;

  void pick(int i) {
    setState(() {
      if (mode == 0) {
        hour = i == 0 ? 12 : i;
        mode = 1;
      } else {
        minute = i * 5;
        widget.onDone(hour, minute, pm);
      }
    });
  }

  Widget number(int i) {
    final angle = (i * 30 - 90) * math.pi / 180;
    return Align(
      alignment: Alignment(math.cos(angle), math.sin(angle)),
      child: GestureDetector(
        behavior: .opaque,
        onTap: () => pick(i),
        child: Container(
          width: 39,
          height: 37,
          alignment: .center,
          decoration: i == selected
              ? BoxDecoration(shape: .circle, border: .all(color: Colors.white))
              : null,
          child: Text(
            '${mode == 0 ? (i == 0 ? 12 : i) : i * 5}',
            style: const TextStyle(
              fontFamily: 'NanumMyeongjo',
              fontSize: 18,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget timeText(String text, int target) {
    final on = mode == target;
    return GestureDetector(
      onTap: () => setState(() => mode = target),
      child: Container(
        width: 61,
        height: 53,
        alignment: .center,
        decoration: on
            ? BoxDecoration(
          borderRadius: .circular(13),
          border: .all(color: Colors.white.withValues(alpha: 0.4)),
        )
            : null,
        child: Text(
          text,
          style: TextStyle(
            fontFamily: 'NanumMyeongjo',
            fontSize: 30,
            fontWeight: FontWeight.w600,
            color: Colors.white.withValues(alpha: on ? 1 : 0.4),
          ),
        ),
      ),
    );
  }

  Widget ampm() {
    return SizedBox(
      width: 43,
      height: 52,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
            ),
          ),
          Column(
            children: [
              ampmText('AM', false),
              ampmText('PM', true),
            ],
          ),
        ],
      ),
    );
  }

  Widget ampmText(String text, bool isPm) {
    final on = pm == isPm;
    return Expanded(
      child: GestureDetector(
        behavior: .opaque,
        onTap: () => setState(() => pm = isPm),
        child: Container(
          alignment: .center,
          decoration: on
              ? BoxDecoration(
            borderRadius: isPm
                ? const BorderRadius.vertical(bottom: Radius.circular(13))
                : const BorderRadius.vertical(top: Radius.circular(13)),
            border: Border.all(color: Colors.white),
          )
              : null,
          child: Text(
            text,
            style: TextStyle(
              fontFamily: 'NanumMyeongjo',
              fontSize: 15,
              color: Colors.white.withValues(alpha: on ? 1 : 0.4),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          mainAxisSize: .min,
          children: [
            Transform.translate(
              offset: Offset(mode == 0 ? -22 : -36 , 0),
              child: Row(
                mainAxisAlignment: .center,
                children: [
                  timeText(hour.toString().padLeft(2, '0'), 0),
                  SizedBox(width: mode == 0 ? 8 : 0),
                  const Text(
                    ':',
                    style: TextStyle(
                      fontFamily: 'NanumMyeongjo',
                      fontSize: 32,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: mode == 0 ? 2 : 11),
                  timeText(minute.toString().padLeft(2, '0'), 1),
                ],
              ),
            ),
            const SizedBox(height: 36),
            SizedBox(
              width: 188,
              height: 188,
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: .circle,
                      border: .all(color: Colors.white),
                    ),
                  ),
                  Transform.rotate(
                    angle: selected * 30 * math.pi / 180,
                    child: Align(
                      alignment: .topCenter,
                      child: Container(
                        width: 1,
                        height: 55,
                        margin: const .only(top: 38),
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Center(
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: .circle,
                      ),
                    ),
                  ),
                  for (int i = 0; i < 12; i++) number(i),
                ],
              ),
            ),
          ],
        ),
        Positioned(right:100, child: ampm())
      ],
    );
  }
}