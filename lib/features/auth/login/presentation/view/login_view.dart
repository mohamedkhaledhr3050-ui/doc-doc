import 'package:doc_doc/core/resources/app_strings.dart';
import 'package:doc_doc/core/shared_widgets/custom_button.dart';
import 'package:doc_doc/core/shared_widgets/custom_txt_form_field.dart';
import 'package:doc_doc/core/theming/styles.dart';
import 'package:doc_doc/features/auth/login/presentation/widgets/already_have_account_text.dart';
import 'package:doc_doc/features/auth/login/presentation/widgets/terms_and_conditions_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();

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
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        CustomTxtFormField(hintText: AppStrings.email),
                        Gap(18.h),
                        CustomTxtFormField(
                          hintText: AppStrings.password,
                          isPassword: true,
                        ),
                        Gap(24.h),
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
                        CustomButton(title: AppStrings.login, onTap: (){}),
                        Gap(30.h),
                        TermsAndConditionsText(),
                        Gap(60.h),
                        AlreadyHaveAccountText(),
                      ],
                    ),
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
