import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/custom_segmented_control.dart';
import '../../../widgets/photo_upload_box.dart';
import '../resource_detail/resource_detail_screen.dart';

class CreateListingScreen extends StatelessWidget {
  const CreateListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        // Optional dark border if we want definition
        shape: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'New Listing',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Society Pool',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Container 1: Basic Info
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                children: [
                  CustomTextField(
                    label: 'ITEM NAME',
                    hintText: 'e.g. Electric Drill',
                  ),
                  SizedBox(height: 20),
                  CustomTextField(
                    label: 'CATEGORY',
                    hintText: 'Select Category',
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.textSecondary,
                    ),
                    enabled: false,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Container 2: Details
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  const CustomTextField(
                    label: 'DESCRIPTION',
                    hintText:
                        'Describe the item condition and usage details...',
                    maxLines: 4,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'AVAILABILITY',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Available for weekend pickup',
                            style: TextStyle(
                              color: AppColors.textPrimary.withValues(
                                alpha: 0.9,
                              ),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      Switch(
                        value: true,
                        onChanged: (bool value) {},
                        activeColor: AppColors.primary,
                        activeTrackColor: AppColors.primary.withValues(
                          alpha: 0.3,
                        ),
                        inactiveThumbColor: AppColors.textSecondary,
                        inactiveTrackColor: AppColors.background,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Container 3: Pricing
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                children: [
                  CustomSegmentedControl(
                    leftText: 'FREE',
                    rightText: 'PAID',
                    isLeftSelected: true,
                  ),
                  SizedBox(height: 24),
                  CustomTextField(
                    label: 'DAILY RATE (\$)',
                    hintText: '0.00',
                    suffixIcon: Icon(
                      Icons.payments_outlined,
                      color: AppColors.textSecondary,
                    ),
                    enabled: false,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Container 4: Photos
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ADD PHOTOS',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.8,
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      PhotoUploadBox(isPrimary: true),
                      SizedBox(width: 16),
                      PhotoUploadBox(),
                      SizedBox(width: 16),
                      PhotoUploadBox(),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Publish Button
            CustomButton(
              text: 'PUBLISH LISTING',
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const ResourceDetailScreen(),
                ),
              ),
            ),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
