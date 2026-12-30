/// OTP input with autofill, paste extraction and resend timer.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Extracts the first run of [length] digits from pasted/SMS text.
String? extractOtp(String text, {int length = 6}) {
  final match =
      RegExp('\\d{$length}').firstMatch(text.replaceAll(RegExp(r'[\s-]'), ''));
  return match?.group(0);
}

String digitsOnly(String text, int length) => text
    .replaceAll(RegExp(r'\D'), '')
    .substring(0, text.replaceAll(RegExp(r'\D'), '').length.clamp(0, length));

/// Countdown state for "resend code" buttons.
class ResendTimer {
  ResendTimer({this.seconds = 30});
  final int seconds;
  DateTime? _started;
  void start([DateTime? now]) => _started = now ?? DateTime.now();
  int remaining([DateTime? now]) {
    if (_started == null) return 0;
    final left =
        seconds - (now ?? DateTime.now()).difference(_started!).inSeconds;
    return left < 0 ? 0 : left;
  }

  bool canResend([DateTime? now]) => remaining(now) == 0;
}

class OtpInput extends StatefulWidget {
  const OtpInput({
    super.key,
    this.length = 6,
    required this.onCompleted,
    this.onChanged,
  });
  final int length;
  final ValueChanged<String> onCompleted;
  final ValueChanged<String>? onChanged;
  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  final _controller = TextEditingController();
  String _value = '';
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handle(String raw) {
    final extracted = extractOtp(raw, length: widget.length);
    final value = extracted ?? digitsOnly(raw, widget.length);
    setState(() => _value = value);
    widget.onChanged?.call(value);
    if (value.length == widget.length) widget.onCompleted(value);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (var i = 0; i < widget.length; i++)
              Container(
                width: 48,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  i < _value.length ? _value[i] : '',
                  style: const TextStyle(fontSize: 22),
                ),
              ),
          ],
        ),
        Positioned.fill(
          child: Opacity(
            opacity: 0,
            child: TextField(
              controller: _controller,
              autofocus: true,
              keyboardType: TextInputType.number,
              autofillHints: const [AutofillHints.oneTimeCode],
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[\d\s-]')),
              ],
              onChanged: _handle,
            ),
          ),
        ),
      ],
    );
  }
}
