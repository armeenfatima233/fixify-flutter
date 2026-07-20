import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../theme/labour_colors.dart';
import '../theme/labour_text_styles.dart';
import '../widgets/labour_button.dart';

const double _otpBoxSize = 64;
const double _otpBoxSpacing = 14;
const double _otpBoxRadius = 14;
const double _otpBorderWidth = 1.5;
const double _otpFocusedBorderWidth = 2;

const double _keypadKeySize = 64;
const double _keypadRowGap = 14;
const double _keypadKeyRadius = 18;
const double _keypadIconSize = 22;

const double _backIconSize = 30;

const double _maxContentWidth = 480;

const List<String?> _otpDigits = ['5', '2', null, null];
const int _focusedOtpIndex = 1;

class _KeypadKeyData {
  const _KeypadKeyData({this.label, this.icon});

  final String? label;
  final IconData? icon;
}

const List<_KeypadKeyData?> _keypadKeys = [
  _KeypadKeyData(label: '1'),
  _KeypadKeyData(label: '2'),
  _KeypadKeyData(label: '3'),
  _KeypadKeyData(label: '4'),
  _KeypadKeyData(label: '5'),
  _KeypadKeyData(label: '6'),
  _KeypadKeyData(label: '7'),
  _KeypadKeyData(label: '8'),
  _KeypadKeyData(label: '9'),
  null,
  _KeypadKeyData(label: '0'),
  _KeypadKeyData(icon: Icons.backspace_outlined),
];

class LabourOtpScreen extends StatelessWidget {
  const LabourOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LabourColors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _BackButton(onTap: () => navigateBack(context, AppRoutes.labourLogin)),
                  const SizedBox(height: 20),
                  Text('Enter the code', style: LabourTextStyles.heading.copyWith(color: LabourColors.textDark)),
                  const SizedBox(height: 8),
                  Text(
                    'Sent to +92 300 1234567',
                    style: LabourTextStyles.body.copyWith(color: LabourColors.textGray),
                  ),
                  const SizedBox(height: 32),
                  const _OtpRow(),
                  const SizedBox(height: 36),
                  const _Keypad(),
                  const Expanded(child: SizedBox()),
                  LabourButton(
                    label: 'Verify',
                    fullWidth: true,
                    onPressed: () => Navigator.of(context).pushNamed(AppRoutes.labourSkillSelection),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(_backIconSize),
      child: Icon(Icons.chevron_left_rounded, size: _backIconSize, color: LabourColors.textDark),
    );
  }
}

class _OtpRow extends StatelessWidget {
  const _OtpRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < _otpDigits.length; i++) ...[
          if (i != 0) const SizedBox(width: _otpBoxSpacing),
          _OtpDigitBox(digit: _otpDigits[i], focused: i == _focusedOtpIndex),
        ],
      ],
    );
  }
}

class _OtpDigitBox extends StatelessWidget {
  const _OtpDigitBox({required this.digit, required this.focused});

  final String? digit;
  final bool focused;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _otpBoxSize,
      height: _otpBoxSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: LabourColors.white,
        borderRadius: BorderRadius.circular(_otpBoxRadius),
        border: Border.all(
          color: focused ? LabourColors.primaryTeal : LabourColors.border,
          width: focused ? _otpFocusedBorderWidth : _otpBorderWidth,
        ),
      ),
      child: Text(digit ?? '', style: LabourTextStyles.heading.copyWith(color: LabourColors.textDark)),
    );
  }
}

class _Keypad extends StatelessWidget {
  const _Keypad();

  static const _keysPerRow = 3;
  static const _rowCount = 4;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var row = 0; row < _rowCount; row++) ...[
          if (row != 0) const SizedBox(height: _keypadRowGap),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var col = 0; col < _keysPerRow; col++) _KeypadKey(data: _keypadKeys[row * _keysPerRow + col]),
            ],
          ),
        ],
      ],
    );
  }
}

class _KeypadKey extends StatelessWidget {
  const _KeypadKey({required this.data});

  final _KeypadKeyData? data;

  @override
  Widget build(BuildContext context) {
    final data = this.data;
    if (data == null) {
      return const SizedBox(width: _keypadKeySize, height: _keypadKeySize);
    }

    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(_keypadKeyRadius),
      child: Container(
        width: _keypadKeySize,
        height: _keypadKeySize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: LabourColors.tealLight,
          borderRadius: BorderRadius.circular(_keypadKeyRadius),
        ),
        child: data.icon != null
            ? Icon(data.icon, size: _keypadIconSize, color: LabourColors.primaryTeal)
            : Text(data.label!, style: LabourTextStyles.heading.copyWith(color: LabourColors.textDark)),
      ),
    );
  }
}
