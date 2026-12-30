import 'package:flutter/material.dart';
import 'package:otp_autofill_kit/otp_autofill_kit.dart';

void main() => runApp(
      MaterialApp(
        home: Scaffold(body: OtpInput(onCompleted: (code) {})),
      ),
    );
