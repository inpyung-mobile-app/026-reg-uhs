import 'package:flutter/material.dart';

class ProgressBar extends StatelessWidget {
  final int step;
  const ProgressBar({super.key, required this.step});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 8,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.4),
            borderRadius: .circular(4),
          ),
        ),
        Row(
          children: [
            for (int i = 1; i <= 5; i++)
              Expanded(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: 8,
                  margin: .only(right: i < 5 ? 3 : 0),
                  decoration: BoxDecoration(
                    color: i <= step ? Colors.white : Colors.transparent,
                    borderRadius: .circular(4),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}