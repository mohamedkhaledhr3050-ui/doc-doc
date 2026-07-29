import 'package:doc_doc/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theming/app_colors.dart';

class CustomTxtFormField extends StatefulWidget {
  const CustomTxtFormField({
    super.key,
    required this.hintText,
    this.isPassword = false,
    this.focusedBorder,
    this.enabledBorder,
    this.hintStyle,
    this.suffixIcon,
    this.contentPadding,
    this.backgroundColor,
    this.controller,
    required this.validator
  });

  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final TextStyle? hintStyle;
  final bool isPassword;
  final Widget? suffixIcon;
  final String hintText;
  final Color? backgroundColor;
  final TextEditingController? controller;
  final String? Function(String?) validator;

  @override
  State<CustomTxtFormField> createState() => _CustomTxtFormFieldState();
}

class _CustomTxtFormFieldState extends State<CustomTxtFormField> {
  late bool _obscureText;

  @override
  void initState() {
    _obscureText = widget.isPassword;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      obscureText: _obscureText,
      style: Styles.font14darkBlueMedium,
      decoration: InputDecoration(
        fillColor: widget.backgroundColor ?? AppColors.veryLightGray,
        filled: true,
        isDense: true,
        hintStyle: Styles.font14lightGrayRegular,
        hintText: widget.hintText,
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
                icon: _obscureText
                    ? Icon(Icons.visibility_off)
                    : Icon(Icons.visibility, color: AppColors.primary,),
              )
            : widget.suffixIcon,
        contentPadding:
            widget.contentPadding ??
            REdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
        enabledBorder:
            widget.enabledBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: const BorderSide(
                color: AppColors.lighterGray,
                width: 1.3,
              ),
            ),
        focusedBorder:
            widget.focusedBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: 1.3,
              ),
            ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(
              color: Colors.red,
              width: 1.3,
          )
        ),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: const BorderSide(
              color: Colors.red,
              width: 1.3,
            )
        ),
      ),
    );
  }
}
