import 'package:flutter/material.dart';

import '../../../../../core/theme/colors.dart';

class AvatarOption extends StatelessWidget {
  final String imagePath;

  final bool isSelected;

  final VoidCallback onTap;

  const AvatarOption({
    super.key,
    required this.imagePath,

    required this.isSelected,

    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),

          border: Border.all(
            color: isSelected ? AppColors.onPrimary : Colors.transparent,

            width: 2,
          ),
        ),

        padding: const EdgeInsets.all(3),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),

          child: Image.asset(
            imagePath,

            fit: BoxFit.cover,

            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: AppColors.gray,

                child: const Icon(Icons.person, color: Colors.white54),
              );
            },
          ),
        ),
      ),
    );
  }
}
