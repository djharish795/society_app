import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class PhotoUploadBox extends StatelessWidget {
  final bool isPrimary;

  const PhotoUploadBox({super.key, this.isPrimary = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isPrimary ? AppColors.primary : AppColors.border,
          style: BorderStyle.solid, 
          width: 1.5,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isPrimary ? Icons.camera_alt_outlined : Icons.add,
              color: isPrimary ? AppColors.primary : AppColors.textSecondary,
              size: 24,
            ),
            if (isPrimary) ...[
              const SizedBox(height: 4),
              const Text(
                'PRIMARY',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
