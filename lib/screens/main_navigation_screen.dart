import 'package:flutter/material.dart';
import 'My_screens/resources_list/resources_list_screen.dart';
import 'My_screens/my_pre_approvals/my_pre_approvals_screen.dart';
import 'My_screens/visitor_approvals/visitor_approvals_screen.dart';
import 'My_screens/resident_talent/resident_talent_screen.dart';
import 'My_screens/pre_approve_guest/pre_approve_guest_screen.dart';
import 'My_screens/more_menu/more_menu_screen.dart';
import '../widgets/custom_bottom_nav_bar.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const ResourcesListScreen(),
    const MyPreApprovalsScreen(),
    const VisitorApprovalsScreen(),
    const ResidentTalentScreen(),
    const MoreMenuScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
