import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/booking_request_card.dart';
import '../../../widgets/pending_approval_card.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  int _selectedTab = 0; // 0 for Sent, 1 for Received

  final List<Map<String, dynamic>> _receivedRequests = [
    {
      'id': '1',
      'avatarUrl': 'https://randomuser.me/api/portraits/men/32.jpg',
      'name': 'Mr lokesh',
      'subtitle': 'FLAT 402-B • GUEST PARKING',
      'message': '"Hey! I have family coming over this weekend. Could I use your guest parking spot from Friday evening to Sunday? Thanks so much!"',
    }
  ];

  void _handleAccept(String id) {
    setState(() => _receivedRequests.removeWhere((r) => r['id'] == id));
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request Accepted!'), backgroundColor: Colors.green));
  }

  void _handleDecline(String id) {
    setState(() => _receivedRequests.removeWhere((r) => r['id'] == id));
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request Declined.'), backgroundColor: Colors.redAccent));
  }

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
        title: const Text('MY BOOKINGS', style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_none, color: AppColors.textSecondary), onPressed: () {}),
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(radius: 14, backgroundImage: NetworkImage('https://randomuser.me/api/portraits/women/44.jpg')),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              // Tabs
              Row(
                children: [
                  InkWell(
                    onTap: () => setState(() => _selectedTab = 0),
                    child: Column(
                      children: [
                        Text('Sent', style: TextStyle(color: _selectedTab == 0 ? AppColors.primary : AppColors.textSecondary, fontSize: 14, fontWeight: _selectedTab == 0 ? FontWeight.w600 : FontWeight.w500)),
                        const SizedBox(height: 8),
                        Container(height: 2, width: 32, color: _selectedTab == 0 ? AppColors.primary : Colors.transparent),
                      ],
                    ),
                  ),
                  const SizedBox(width: 32),
                  InkWell(
                    onTap: () => setState(() => _selectedTab = 1),
                    child: Column(
                      children: [
                        Text('Received', style: TextStyle(color: _selectedTab == 1 ? AppColors.primary : AppColors.textSecondary, fontSize: 14, fontWeight: _selectedTab == 1 ? FontWeight.w600 : FontWeight.w500)),
                        const SizedBox(height: 8),
                        Container(height: 2, width: 32, color: _selectedTab == 1 ? AppColors.primary : Colors.transparent),
                      ],
                    ),
                  ),
                ],
              ),
              Container(height: 1, width: double.infinity, color: AppColors.border),
              const SizedBox(height: 32),

              if (_selectedTab == 0) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('Active Requests', style: TextStyle(color: AppColors.textPrimary, fontSize: 22, fontWeight: FontWeight.w600)),
                    const Text('3 TOTAL', style: TextStyle(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.0)),
                  ],
                ),
                const SizedBox(height: 16),
                const BookingRequestCard(imageUrl: 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&q=80&w=200', title: 'Rooftop Pool', status: BookingStatus.pending, dateTime: 'Oct 24, 2023 • 14:00 - 16:00', locationInfo: 'BLOCK A, LEVEL 42', locationIcon: Icons.location_on_outlined),
                const BookingRequestCard(imageUrl: 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?auto=format&fit=crop&q=80&w=200', title: 'Private Gym', status: BookingStatus.confirmed, dateTime: 'Oct 22, 2023 • 08:00 - 09:30', locationInfo: 'ACCESS CODE: 8821', locationIcon: Icons.shield_outlined),
                const BookingRequestCard(imageUrl: 'https://images.unsplash.com/photo-1497366216548-37526070297c?auto=format&fit=crop&q=80&w=200', title: 'Meeting Room B', status: BookingStatus.cancelled, dateTime: 'Oct 20, 2023 • 11:00 - 12:00', locationInfo: 'FACILITY MAINTENANCE', locationIcon: Icons.error_outline),
              ],

              if (_selectedTab == 1) ...[
                const Text('Pending Approval', style: TextStyle(color: AppColors.textPrimary, fontSize: 22, fontWeight: FontWeight.w600)),
                const SizedBox(height: 16),
                if (_receivedRequests.isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 24.0),
                    child: Center(child: Text('No received requests currently.', style: TextStyle(color: AppColors.textSecondary))),
                  ),
                ..._receivedRequests.map((req) => Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: PendingApprovalCard(
                    avatarUrl: req['avatarUrl'],
                    name: req['name'],
                    subtitle: req['subtitle'],
                    message: req['message'],
                    onAccept: () => _handleAccept(req['id']),
                    onDecline: () => _handleDecline(req['id']),
                  ),
                )),
              ],

              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}
