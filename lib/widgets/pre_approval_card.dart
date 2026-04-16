import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

enum PreApprovalStatus { active, used, expired }

class PreApprovalCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String arrivalDate;
  final PreApprovalStatus status;
  final bool isIconPlaceholder;

  const PreApprovalCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.arrivalDate,
    required this.status,
    this.isIconPlaceholder = false,
  });

  @override
  Widget build(BuildContext context) {
    bool isActive = status == PreApprovalStatus.active;
    bool isExpired = status == PreApprovalStatus.expired;

    Color labelColor;
    Color labelBg;
    String labelText;

    if (isActive) {
      labelColor = Colors.greenAccent;
      labelBg = Colors.green.withValues(alpha: 0.15);
      labelText = 'ACTIVE';
    } else if (isExpired) {
      labelColor = Colors.redAccent.withValues(alpha: 0.7);
      labelBg = Colors.red.withValues(alpha: 0.1);
      labelText = 'EXPIRED';
    } else {
      labelColor = AppColors.textSecondary;
      labelBg = AppColors.background.withValues(alpha: 0.5);
      labelText = 'USED';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppColors.background,
              shape: BoxShape.circle,
            ),
            child: isIconPlaceholder
                ? const Icon(Icons.person_outline, color: AppColors.textSecondary)
                : ClipOval(
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      color: isActive ? null : Colors.black.withValues(alpha: 0.5),
                      colorBlendMode: isActive ? null : BlendMode.darken,
                    ),
                  ),
          ),
          const SizedBox(width: 16),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: isActive ? AppColors.textPrimary : AppColors.textSecondary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Arrival: $arrivalDate',
                  style: TextStyle(
                    color: AppColors.textSecondary.withValues(alpha: isActive ? 1.0 : 0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          // Status
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: labelBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  labelText,
                  style: TextStyle(
                    color: labelColor,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              if (isActive) ...[
                const SizedBox(height: 6),
                const Icon(Icons.qr_code_2, color: AppColors.textSecondary, size: 16),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
