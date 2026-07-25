import 'dart:ui';

import 'package:doc_doc/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract final class Styles {
  static TextStyle font24black700weight = TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 24.sp,
    color: Colors.black
  );

  static TextStyle font32blueBold = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 32.sp,
    color: AppColors.primary
  );

  static TextStyle font15gray400 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14.sp,
    color: AppColors.gray
  );

  static TextStyle font16white400 = TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 16.sp,
      color: Colors.white
  );
}