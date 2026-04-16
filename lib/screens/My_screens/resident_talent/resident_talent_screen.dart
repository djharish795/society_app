import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/custom_filter_chip.dart';
import '../../../widgets/talent_card.dart';
import '../talent_detail/talent_detail_screen.dart';

class ResidentTalentScreen extends StatefulWidget {
  const ResidentTalentScreen({super.key});

  @override
  State<ResidentTalentScreen> createState() => _ResidentTalentScreenState();
}

class _ResidentTalentScreenState extends State<ResidentTalentScreen> {
  int _selectedTabIndex = 0;
  String _searchQuery = '';

  final List<String> _tabs = ['All', 'Home Services', 'Tutoring', 'Fitness'];
  
  final List<Map<String, dynamic>> _talents = [
    {
      'category': 'Tutoring',
      'imageUrl': 'https://randomuser.me/api/portraits/women/44.jpg',
      'title': 'French Language Tutor',
      'rating': '4.9',
      'nameAndFlat': 'Isabelle Martin • Flat 402',
      'badgeText': 'EXPERT',
      'buttonText': 'VIEW PROFILE',
    },
    {
      'category': 'Fitness',
      'imageUrl': 'https://randomuser.me/api/portraits/men/32.jpg',
      'title': 'Personal Trainer',
      'rating': '5.0',
      'nameAndFlat': 'David Chen • Flat 1205',
      'badgeText': 'TOP RATED',
      'buttonText': 'MESSAGE',
    },
    {
      'category': 'Home Services',
      'imageUrl': 'https://randomuser.me/api/portraits/women/65.jpg',
      'title': 'Art & Oil Painting',
      'rating': '4.8',
      'nameAndFlat': 'Elena Rossi • Flat 803',
      'badgeText': 'CREATIVE',
      'buttonText': 'VIEW PROFILE',
    },
    {
      'category': 'Tutoring',
      'imageUrl': 'https://randomuser.me/api/portraits/men/44.jpg',
      'title': 'Web Development',
      'rating': '4.7',
      'nameAndFlat': 'Marcus Thorne • Flat 2101',
      'badgeText': 'TECH',
      'buttonText': 'VIEW PROFILE',
    },
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredTalents = _talents.where((t) {
      if (_selectedTabIndex != 0 && t['category'] != _tabs[_selectedTabIndex]) return false;
      if (_searchQuery.isNotEmpty && !t['title'].toString().toLowerCase().contains(_searchQuery.toLowerCase())) return false;
      return true;
    }).toList();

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
        title: const Text('RESIDENT TALENT', style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1.0), child: Container(color: AppColors.border, height: 1.0)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16)),
                child: TextField(
                  onChanged: (text) => setState(() => _searchQuery = text),
                  style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
                  decoration: const InputDecoration(
                    icon: Icon(Icons.search, color: AppColors.textSecondary, size: 20),
                    hintText: 'Search talents or services...',
                    hintStyle: TextStyle(color: AppColors.textHint, fontSize: 13),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(_tabs.length, (index) {
                    return CustomFilterChip(
                      label: _tabs[index],
                      isSelected: _selectedTabIndex == index,
                      onTap: () => setState(() => _selectedTabIndex = index),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 24),
              
              ...filteredTalents.map((t) => TalentCard(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TalentDetailScreen())),
                    imageUrl: t['imageUrl'],
                    title: t['title'],
                    rating: t['rating'],
                    nameAndFlat: t['nameAndFlat'],
                    badgeText: t['badgeText'],
                    buttonText: t['buttonText'],
                  )),
                  
              if (filteredTalents.isEmpty)
                const Center(child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: Text('No resources found.', style: TextStyle(color: AppColors.textSecondary)),
                )),
              
              const SizedBox(height: 60), 
            ],
          ),
        ),
      ),
    );
  }
}
