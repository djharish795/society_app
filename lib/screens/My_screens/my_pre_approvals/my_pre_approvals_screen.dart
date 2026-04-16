import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/pre_approval_card.dart';
import '../pre_approve_guest/pre_approve_guest_screen.dart';

class MyPreApprovalsScreen extends StatelessWidget {
  const MyPreApprovalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text(
          'My Pre-approvals',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: AppColors.border, height: 1.0),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'CURRENT RESIDENTS & GUESTS',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const Text(
                    '03',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Active Cards
              const PreApprovalCard(
                imageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
                name: 'Julian Alexander',
                arrivalDate: 'Oct 24, 2023',
                status: PreApprovalStatus.active,
              ),
              const PreApprovalCard(
                imageUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
                name: 'Elena Rossi',
                arrivalDate: 'Oct 25, 2023',
                status: PreApprovalStatus.active,
              ),

              const SizedBox(height: 32),
              const Text(
                'PAST & EXPIRED',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 16),

              // Past Cards
              const PreApprovalCard(
                imageUrl: 'https://randomuser.me/api/portraits/men/55.jpg',
                name: 'Marcus Thorne',
                arrivalDate: 'Oct 20, 2023',
                status: PreApprovalStatus.used,
              ),
              const PreApprovalCard(
                imageUrl: '',
                name: 'Private Guest',
                arrivalDate: 'Oct 18, 2023',
                status: PreApprovalStatus.expired,
                isIconPlaceholder: true,
              ),
              const SizedBox(height: 80), 
            ],
          ),
        ),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.25),
              blurRadius: 16,
              spreadRadius: 4,
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PreApproveGuestScreen())),
          backgroundColor: AppColors.primary,
          child: const Icon(Icons.add, color: AppColors.background, size: 28),
        ),
      ),
    );
  }
}
