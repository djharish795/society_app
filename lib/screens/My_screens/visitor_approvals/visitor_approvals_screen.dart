import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/visitor_request_card.dart';

class VisitorApprovalsScreen extends StatefulWidget {
  const VisitorApprovalsScreen({super.key});

  @override
  State<VisitorApprovalsScreen> createState() => _VisitorApprovalsScreenState();
}

class _VisitorApprovalsScreenState extends State<VisitorApprovalsScreen> {
  final List<Map<String, dynamic>> _requests = [
    {
      'id': '1',
      'imageUrl': 'https://img.freepik.com/free-vector/delivery-man-with-box_23-2148287515.jpg?size=338&ext=jpg',
      'name': 'Elena Rodriguez',
      'visitorType': 'Food Delivery',
      'destination': 'Doorstep',
      'timeElapsed': '2 mins',
      'initiatedBy': 'Guard Samuel K. at Main Gate',
      'badgeIcon': Icons.moped,
      'useIllustration': true,
    },
    {
      'id': '2',
      'imageUrl': 'https://randomuser.me/api/portraits/men/55.jpg',
      'name': 'Marcus Thorne',
      'visitorType': 'Guest',
      'destination': 'Social Visit',
      'timeElapsed': '5 mins',
      'initiatedBy': 'Guard Jessica V. at North Entrance',
      'badgeIcon': Icons.person,
      'useIllustration': false,
    }
  ];

  void _handleDeny(String id) {
    setState(() {
      _requests.removeWhere((element) => element['id'] == id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Visitor denied. Access removed.'),
        backgroundColor: Colors.redAccent,
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _handleApprove(String id) {
    setState(() {
      _requests.removeWhere((element) => element['id'] == id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 8),
            Text('Visitor approved successfully!'),
          ],
        ),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 1),
      ),
    );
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
        title: const Text(
          'VISITOR APPROVALS',
          style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.0),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: AppColors.textSecondary),
            onPressed: () {},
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Pending Clearance', style: TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                  Text('${_requests.length} WAITING', style: TextStyle(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                ],
              ),
              const SizedBox(height: 16),
              
              ..._requests.map((req) {
                return VisitorRequestCard(
                  imageUrl: req['imageUrl'],
                  name: req['name'],
                  visitorType: req['visitorType'],
                  destination: req['destination'],
                  timeElapsed: req['timeElapsed'],
                  initiatedBy: req['initiatedBy'],
                  badgeIcon: req['badgeIcon'],
                  useIllustration: req['useIllustration'],
                  onApprove: () => _handleApprove(req['id']),
                  onDeny: () => _handleDeny(req['id']),
                );
              }),
              
              if (_requests.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40.0),
                  child: Center(
                    child: Text('No pending visitor requests.', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                  ),
                ),
                
              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}
