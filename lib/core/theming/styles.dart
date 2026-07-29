import 'dart:ui';

import 'package:doc_doc/core/theming/app_colors.dart';
import 'package:doc_doc/core/theming/font_weight_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract final class Styles {
  static TextStyle font24blackBold = TextStyle(
    fontWeight: FontWeightHelper.bold,
    fontSize: 24.sp,
    color: Colors.black
  );

  static TextStyle font32blueBold = TextStyle(
    fontWeight: FontWeightHelper.bold,
    fontSize: 32.sp,
    color: AppColors.primary
  );

  static TextStyle font24blueBold = TextStyle(
      fontWeight: FontWeightHelper.bold,
      fontSize: 24.sp,
      color: AppColors.primary
  );

  static TextStyle font14grayRegular = TextStyle(
    fontWeight: FontWeightHelper.regular,
    fontSize: 14.sp,
    color: AppColors.gray
  );

  static TextStyle font14lightGrayRegular = TextStyle(
      fontWeight: FontWeightHelper.regular,
      fontSize: 14.sp,
      color: AppColors.lightGray
  );

  static TextStyle font14darkBlueMedium = TextStyle(
      fontWeight: FontWeightHelper.medium,
      fontSize: 14.sp,
      color: AppColors.darkBlue
  );

  static TextStyle font15darkBlueMedium = TextStyle(
      fontWeight: FontWeightHelper.medium,
      fontSize: 15.sp,
      color: AppColors.darkBlue
  );

  static TextStyle font13blueRegular = TextStyle(
      fontWeight: FontWeightHelper.regular,
      fontSize: 13.sp,
      color: AppColors.primary
  );

  static TextStyle font13darkBlueRegular = TextStyle(
      fontWeight: FontWeightHelper.regular,
      fontSize: 13.sp,
      color: AppColors.darkBlue
  );

  static TextStyle font13blueSemiBold = TextStyle(
      fontWeight: FontWeightHelper.semibold,
      fontSize: 13.sp,
      color: AppColors.primary
  );

  static TextStyle font14blueSemiBold = TextStyle(
      fontWeight: FontWeightHelper.semibold,
      fontSize: 14.sp,
      color: AppColors.primary
  );

  static TextStyle font16whiteSemiBold = TextStyle(
      fontWeight: FontWeightHelper.semibold,
      fontSize: 16.sp,
      color: Colors.white
  );
}