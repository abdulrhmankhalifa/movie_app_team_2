import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../core/constants/authentication_constants.dart';

Widget textForgetPassword(VoidCallback onPressed) {
  return TextButton(
    onPressed: onPressed,
    child: Text(
      textAlign: .end,
      AuthHardCoded.forgetPasswordQ,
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
        AuthHardCoded.dontHaveAccount,
        style: AppTheme.appTheme.textTheme.labelSmall!.copyWith(
          fontWeight: .w900,
        ),
      ),
      TextButton(
        onPressed: onPressed,
        child: Text(
          AuthHardCoded.createAccount,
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
        AuthHardCoded.alreadyHaveAccount,
        style: AppTheme.appTheme.textTheme.labelSmall!.copyWith(
          fontWeight: .w900,
        ),
      ),
      TextButton(
        onPressed: onPressed,
        child: Text(
          AuthHardCoded.login,
          style: AppTheme.appTheme.textTheme.labelSmall!.copyWith(
            fontWeight: .w900,
            color: AppColors.onPrimary,
          ),
        ),
      ),
    ],
  );
}
