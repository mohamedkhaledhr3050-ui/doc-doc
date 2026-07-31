
import 'package:doc_doc/core/resources/app_strings.dart';
import 'package:doc_doc/core/shared_widgets/custom_button.dart';
import 'package:doc_doc/features/auth/signup/presentation/cubit/sign_up_cubit.dart';
import 'package:doc_doc/features/auth/signup/presentation/widgets/sign_up_bloc_listener.dart';
import 'package:doc_doc/features/auth/signup/presentation/widgets/sign_up_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/theming/styles.dart';
import '../../../login/presentation/widgets/terms_and_conditions_text.dart';
import '../widgets/already_have_account_text.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 30.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.createAcc,
                  style: Styles.font24blueBold,
                ),
                Gap(8.h),
                Text(
                  AppStrings.signUpHeaderDesc,
                  style: Styles.font14grayRegular,
                ),
                Gap(36.h),
                Column(
                  children: [
                    const SignUpForm(),
                    Gap(40.h),
                    CustomButton(
                      title: AppStrings.createAcc,
                      onTap: () {
                        validateThenDoSignup(context);
                      },
                    ),
                    Gap(16.h),
                    const TermsAndConditionsText(),
                    Gap(30.h),
                    const AlreadyHaveAccountText(),
                    const SignUpBlocListener(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void validateThenDoSignup(BuildContext context) {
    if (context.read<SignUpCubit>().formKey.currentState!.validate()) {
      context.read<SignUpCubit>().emitSignUpStates();
    }
  }
}