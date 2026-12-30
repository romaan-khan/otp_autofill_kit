import 'package:flutter_test/flutter_test.dart';
import 'package:otp_autofill_kit/otp_autofill_kit.dart';

void main() {
  test('extracts from SMS text', () {
    expect(extractOtp('Your code is 482 913. Do not share.'), '482913');
    expect(extractOtp('no code'), isNull);
  });
  test('resend timer', () {
    final t = ResendTimer(seconds: 30)..start(DateTime(2026));
    expect(t.remaining(DateTime(2026, 1, 1, 0, 0, 10)), 20);
    expect(t.canResend(DateTime(2026, 1, 1, 0, 0, 10)), isFalse);
  });
}
