import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/menu_item_tile.dart';
import '../../../widgets/highlight_menu_card.dart';
import '../resident_talent/resident_talent_screen.dart';
import '../pre_approve_guest/pre_approve_guest_screen.dart';
import '../my_pre_approvals/my_pre_approvals_screen.dart';
import '../visitor_approvals/visitor_approvals_screen.dart';

class MoreMenuScreen extends StatelessWidget {
  const MoreMenuScreen({super.key});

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
          'CONCIERGE HUB',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 15,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 1.5),
                ),
                child: const CircleAvatar(
                  radius: 14,
                  backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/32.jpg'),
                ),
              ),
            ),
          ),
        ],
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
              
              // Profile Identity
              const Text(
                'PREMIUM RESIDENT',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Julian Vance',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Penthouse 502',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 24),
              Container(height: 1, width: double.infinity, color: AppColors.border),
              const SizedBox(height: 24),

              // Highlight Menu Card
              HighlightMenuCard(
                icon: Icons.stars,
                title: 'Talent Pool',
                subtitle: 'Browse exclusive services',
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ResidentTalentScreen())),
              ),
              const SizedBox(height: 16),

              // Standard Menu Options block
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    MenuItemTile(
                      icon: Icons.person_add_alt_1_outlined,
                      title: 'Pre-approve Guest',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PreApproveGuestScreen())),
                    ),
                    MenuItemTile(
                      icon: Icons.shield_outlined,
                      title: 'My Pre-approvals',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MyPreApprovalsScreen())),
                    ),
                    MenuItemTile(
                      icon: Icons.fact_check_outlined,
                      title: 'Visitor Approvals',
                      hasNotification: true,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const VisitorApprovalsScreen())),
                    ),
                    MenuItemTile(
                      icon: Icons.notifications_none,
                      title: 'My Alerts',
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // Logout Button
              Center(
                child: InkWell(
                  onTap: () {},
                  child: const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.logout, color: Color(0xFFF09A8D), size: 18),
                        SizedBox(width: 8),
                        Text(
                          'LOGOUT',
                          style: TextStyle(
                            color: Color(0xFFF09A8D),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 48),

              // Footer Version
              const Center(
                child: Text(
                  'SOCIETY POOL V4.2.0',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 8,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2.0,
                  ),
                ),
              ),
              const SizedBox(height: 80), 
            ],
          ),
        ),
      ),
    );
  }
}
