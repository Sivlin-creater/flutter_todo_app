import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:todoflutter/utils/extensions.dart';

class CommonTextfield extends StatelessWidget {
  const CommonTextfield({super.key, required this.title, required this.hintText, this.controller, this.maxLines, this.suffixIcon, this.readOnly=false});

  final String title;
  final String hintText;
  final TextEditingController? controller;
  final int? maxLines;
  final Widget? suffixIcon;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: context.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const Gap(10),
        TextField(
          readOnly: readOnly,
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          autocorrect: false,
          controller: controller,
          decoration: InputDecoration(
            hintText: hintText,
            suffixIcon: suffixIcon,
          ),
          maxLines: maxLines,
        ),
        
      ],
    );
  }
}