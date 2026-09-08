import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/login_assets.dart';
import 'package:movies_app/core/theme/colors.dart';

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 40,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color:AppColors.primary,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.onPrimary, width: 2),
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 40,
              height: 34,
              decoration:  BoxDecoration(
                color: AppColors.onPrimary ,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color:AppColors.onPrimary, width: 2),
                ),

                child: Center(
                  child: Image.asset(LoginAssets.usaIcon),  
                ),
              ),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.onPrimary, width: 2),
                ),
                child: Center(
                  child:Image.asset(LoginAssets.egyIcon) ,
                ),

              ),

            ],
          ),
        ],
      ),
    );
  }
}