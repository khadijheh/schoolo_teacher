import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/utils/size_config.dart';

class ScoreInputField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final Function(String) onSubmitted;

  const ScoreInputField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(3),
      ],
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey.shade50,
        hintText: '--',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.zero,
      ),
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: SizeConfig.defualtSize! * 1.8,
        color: Colors.grey.shade800,
      ),
      onSubmitted: onSubmitted,
    );
  }
}