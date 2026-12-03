import 'package:flutter/material.dart';

class Textfield extends StatefulWidget {
  final String hint;
  final bool isAge; // true면 나이 칸, false면 이름 칸
  final void Function(String value)? onValid;

  const Textfield({
    super.key,
    required this.hint,
    this.isAge = false, // 안 적으면 이름 칸
    this.onValid,
  });

  @override
  State<Textfield> createState() => _TextfieldState();
}

class _TextfieldState extends State<Textfield> {
  final TextEditingController _controller = TextEditingController();
  String? _error;

  String? _validateName(String text) {
    if (text.isEmpty) return '이름을 입력해주세요.';
    if (!RegExp(r'^[가-힣ㄱ-ㅎㅏ-ㅣa-zA-Z\s]+$').hasMatch(text)) {
      return '이름에는 한글이나 영어만 입력해주세요.';
    }
    if (text.length < 2 || text.length > 20) return '이름은 2자 이상 20자 이하로 입력해주세요.';
    return null;
  }

  String? _validateAge(String text) {
    if (text.isEmpty) return '나이를 입력해주세요.';
    final age = int.tryParse(text);
    if (age == null) return '나이에는 숫자만 입력해주세요.';
    if (age < 1 || age > 100) return '나이는 1살부터 100살까지 입력해주세요.';
    return null;
  }

  // 엔터를 눌렀을 때 실행
  void _submit(String value) {
    final text = value.trim();

    String? error;
    if (widget.isAge) {
      error = _validateAge(text);
    } else {
      error = _validateName(text);
    }

    setState(() => _error = error);

    if (error == null) {
      widget.onValid?.call(text);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 284,
      child: TextField(
        controller: _controller,
        textAlignVertical: TextAlignVertical.center,
        keyboardType: widget.isAge ? TextInputType.number : TextInputType.text,
        maxLines: 1,
        textInputAction: TextInputAction.done,
        onSubmitted: _submit,
        cursorColor: Colors.white,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
        decoration: InputDecoration(
          constraints: const BoxConstraints.tightFor(height: 53),
          isDense: true,
          hintText: widget.hint,
          hintStyle: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Colors.white.withValues(alpha: 0.6),
            letterSpacing: -0.2,
          ),
          errorText: _error,
          errorStyle: const TextStyle(fontSize: 12, color: Color(0xffFF9AA2)),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(33),
            borderSide: BorderSide(
              color: Colors.white.withValues(alpha: 0.6),
              width: 0.4,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(33),
            borderSide: BorderSide(
              color: Colors.white.withValues(alpha: 0.6),
              width: 1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(33),
            borderSide: const BorderSide(color: Color(0xffFF9AA2), width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(33),
            borderSide: const BorderSide(color: Color(0xffFF9AA2), width: 1),
          ),
        ),
      ),
    );
  }
}