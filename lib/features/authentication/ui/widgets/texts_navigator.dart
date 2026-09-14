import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/theme/colors.dart';

Widget textForgetPassword(VoidCallback onPressed) {
  return TextButton(
    onPressed: onPressed,
    child: Text(
      textAlign: .end,
      'Forget Password ? ',
      style: AppTheme.appTheme.textTheme.labelSmall?.copyWith(
        color: AppColors.onPrimary,
      ),
    ),
  );
}

Widget textCreateOne(VoidCallback onPressed) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        "Don't Have Account ? ",
        style: AppTheme.appTheme.textTheme.labelSmall!.copyWith(
          fontWeight: .w900,
        ),
      ),
      TextButton(
        onPressed: onPressed,
        child: Text(
          "Create One",
          style: AppTheme.appTheme.textTheme.labelSmall!.copyWith(
            fontWeight: .w900,
            color: AppColors.onPrimary,
          ),
        ),
      ),
    ],
  );
}
Widget alreadyHaveAccount(VoidCallback onPressed) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        "Already Have Account ? ",
        style: AppTheme.appTheme.textTheme.labelSmall!.copyWith(
          fontWeight: .w900,
        ),
      ),
      TextButton(
        onPressed: onPressed,
        child: Text(
          "Login",
          style: AppTheme.appTheme.textTheme.labelSmall!.copyWith(
            fontWeight: .w900,
            color: AppColors.onPrimary,
          ),
        ),
      ),
    ],
  );
}