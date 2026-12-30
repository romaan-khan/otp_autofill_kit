# otp_autofill_kit

OTP input for Flutter with SMS autofill hints, paste-anywhere extraction, boxed display, resend countdown, and completion callbacks.

## Install

```yaml
dependencies:
  otp_autofill_kit: ^0.1.0
```

## Usage

```dart
OtpInput(length: 6, onCompleted: (code) => verify(code))
```

## License

MIT © Romaan Ahmad Khan
