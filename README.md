# otp_autofill_kit

[![pub package](https://img.shields.io/pub/v/otp_autofill_kit.svg)](https://pub.dev/packages/otp_autofill_kit) [![pub points](https://img.shields.io/pub/points/otp_autofill_kit)](https://pub.dev/packages/otp_autofill_kit/score) [![likes](https://img.shields.io/pub/likes/otp_autofill_kit)](https://pub.dev/packages/otp_autofill_kit)

**OTP input with SMS autofill, paste-anywhere and resend countdown.**

## Why

OTP screens fail in boring ways: autofill doesn't trigger, pasting `Your code is 123-456` does nothing, boxes lose focus, and the resend button can be spammed. Every fintech app rebuilds this badly.

## Features

- `AutofillHints.oneTimeCode` — SMS / keyboard autofill works out of the box
- Paste anywhere: extracts the code from full SMS text, spaces and dashes included
- Boxed digit display with theme-aware borders
- `onCompleted` fires exactly when the code is full; `onChanged` for live validation
- `ResendTimer` countdown for resend buttons
- Configurable length (4, 6, 8…)
- Zero dependencies beyond Flutter

## Installation

```yaml
dependencies:
  otp_autofill_kit: ^0.1.1
```

```bash
flutter pub add otp_autofill_kit
```

## Usage

```dart
import 'package:flutter/material.dart';
import 'package:otp_autofill_kit/otp_autofill_kit.dart';

OtpInput(
  length: 6,
  onChanged: (code) => setState(() => _code = code),
  onCompleted: (code) => verifyOtp(code),
)

// Resend countdown
final timer = ResendTimer(seconds: 30)..start();
ElevatedButton(
  onPressed: timer.canResend() ? resend : null,
  child: Text(timer.canResend()
      ? 'Resend code'
      : 'Resend in \${timer.remaining()}s'),
)

// Helpers are public too:
extractOtp('Your code is 123-456'); // '123456'
```

## API

| API | Description |
| --- | --- |
| `OtpInput` | `length` (6), `onCompleted`, `onChanged` |
| `extractOtp(text, length)` | First run of N digits in pasted/SMS text, or null |
| `digitsOnly(text, length)` | Strips non-digits, truncates to length |
| `ResendTimer` | `start()`, `remaining()`, `canResend()` |

## How it works

One invisible, autofill-enabled text field sits over the digit boxes, so the platform keyboard, SMS autofill and paste all feed a single source of truth — no focus juggling between six fields. Input is normalised (spaces/dashes stripped, code extracted from surrounding text) before callbacks fire.

## Example

See [`example/example.dart`](example/example.dart) for a runnable minimal example.

## Contributing

Issues and pull requests are welcome on [GitHub](https://github.com/romaan-khan/otp_autofill_kit).

## License

MIT © Romaan Ahmad Khan
