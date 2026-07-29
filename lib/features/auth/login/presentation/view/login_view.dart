import 'package:doc_doc/core/resources/app_strings.dart';
import 'package:doc_doc/core/shared_widgets/custom_button.dart';
import 'package:doc_doc/core/theming/styles.dart';
import 'package:doc_doc/features/auth/login/data/models/login_request_body.dart';
import 'package:doc_doc/features/auth/login/presentation/cubit/login_cubit.dart';
import 'package:doc_doc/features/auth/login/presentation/widgets/already_have_account_text.dart';
import 'package:doc_doc/features/auth/login/presentation/widgets/email_and_password.dart';
import 'package:doc_doc/features/auth/login/presentation/widgets/login_bloc_listener.dart';
import 'package:doc_doc/features/auth/login/presentation/widgets/terms_and_conditions_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: REdgeInsets.symmetric(horizontal: 30, vertical: 30),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.loginWelcome, style: Styles.font24blueBold),
                  Gap(8.h),
                  Text(AppStrings.loginDesc, style: Styles.font14grayRegular),
                  Gap(36.h),
                  Column(
                    children: [
                      const EmailAndPassword(),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            AppStrings.forgotPassword,
                            style: Styles.font13blueRegular,
                          ),
                        ),
                      ),
                      Gap(32.h),
                      CustomButton(title: AppStrings.login, onTap: () {validateToLoin(context);}),
                      Gap(30.h),
                      const TermsAndConditionsText(),
                      Gap(60.h),
                      const AlreadyHaveAccountText(),
                      const LoginBlocListener()
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void validateToLoin(BuildContext context) {
    if (context.read<LoginCubit>().formKey.currentState!.validate()) {
      context.read<LoginCubit>().emitLoginStates(
        LoginRequestBody(
          password: context.read<LoginCubit>().passwordController.text,
          email: context.read<LoginCubit>().emailController.text,
        ),
      );
    }
  }
}
