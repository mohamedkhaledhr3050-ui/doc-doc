import 'package:doc_doc/core/resources/app_strings.dart';
import 'package:doc_doc/core/theming/styles.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/routing/routes.dart';

class DontHaveAccountText extends StatelessWidget {
  const DontHaveAccountText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: AppStrings.dontHaveAcc,
            style: Styles.font13darkBlueRegular
          ),
          TextSpan(
            text: ' Sign Up',
            style: Styles.font13blueSemiBold,
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                context.pushNamed(Routes.signup);
              },
          ),
        ]
      ),
    );
  }
}
