import 'package:doc_doc/core/helpers/validator.dart';
import 'package:doc_doc/features/auth/login/presentation/cubit/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/resources/app_strings.dart';
import '../../../../../core/shared_widgets/custom_txt_form_field.dart';

class EmailAndPassword extends StatefulWidget {
  const EmailAndPassword({super.key});

  @override
  State<EmailAndPassword> createState() => _EmailAndPasswordState();
}

class _EmailAndPasswordState extends State<EmailAndPassword> {

  @override
  void dispose() {
    context.read<LoginCubit>().passwordController.dispose();
    context.read<LoginCubit>().emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<LoginCubit>().formKey,
      child: Column(
        children: [
          CustomTxtFormField(
            hintText: AppStrings.email,
            controller: context.read<LoginCubit>().emailController,
            validator: Validators.validateEmail,
          ),
          Gap(18.h),
          CustomTxtFormField(
            hintText: AppStrings.password,
            isPassword: true,
            controller: context.read<LoginCubit>().passwordController,
            validator: Validators.validatePassword,
          ),
          Gap(24.h),
        ],
      ),
    );
  }
}
