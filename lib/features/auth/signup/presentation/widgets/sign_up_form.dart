import 'package:doc_doc/core/helpers/validator.dart';
import 'package:doc_doc/features/auth/signup/presentation/cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/resources/app_strings.dart';
import '../../../../../core/shared_widgets/custom_txt_form_field.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _EmailAndPasswordState();
}

class _EmailAndPasswordState extends State<SignUpForm> {

  @override
  void dispose() {
    context.read<SignUpCubit>().nameController.dispose();
    context.read<SignUpCubit>().emailController.dispose();
    context.read<SignUpCubit>().phoneController.dispose();
    context.read<SignUpCubit>().passwordController.dispose();
    context.read<SignUpCubit>().passwordConfirmationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<SignUpCubit>().formKey,
      child: Column(
        children: [
          CustomTxtFormField(
            hintText: AppStrings.name,
            controller: context.read<SignUpCubit>().nameController,
            validator: Validators.validateName,
          ),
          Gap(18.h),
          CustomTxtFormField(
            hintText: AppStrings.phone,
            controller: context.read<SignUpCubit>().phoneController,
            validator: Validators.validatePhone,
          ),
          Gap(18.h),
          CustomTxtFormField(
            hintText: AppStrings.email,
            controller: context.read<SignUpCubit>().emailController,
            validator: Validators.validateEmail,
          ),
          Gap(18.h),
          CustomTxtFormField(
            hintText: AppStrings.password,
            controller: context.read<SignUpCubit>().passwordController,
            validator: Validators.validatePassword,
            isPassword: true,
          ),
          Gap(18.h),
          CustomTxtFormField(
            hintText: AppStrings.confirmPassword,
            controller: context.read<SignUpCubit>().passwordConfirmationController,
            validator: (value) => Validators.validateConfirmPassword(value, context.read<SignUpCubit>().passwordController.text) ,
            isPassword: true,
          ),
          Gap(24.h),
        ],
      ),
    );
  }
}
