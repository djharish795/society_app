import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/primary_service_card.dart';
import '../../../widgets/secondary_info_card.dart';
import '../../../widgets/feedback_card.dart';
import '../review_sheet/review_sheet_screen.dart';

class TalentDetailScreen extends StatefulWidget {
  const TalentDetailScreen({super.key});

  @override
  State<TalentDetailScreen> createState() => _TalentDetailScreenState();
}

class _TalentDetailScreenState extends State<TalentDetailScreen> {
  bool _isFavorite = false;
  bool _isLoadingHeart = false;
  bool _showAllReviews = false;
  
  void _toggleHeart() {
    if (_isFavorite || _isLoadingHeart) return; // Prevent multiple taps
    setState(() => _isLoadingHeart = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isFavorite = true;
          _isLoadingHeart = false;
        });
      }
    });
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
          icon: const Icon(Icons.arrow_back, color: AppColors.textSecondary),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text('Isabelle Martin', style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined, color: AppColors.textSecondary, size: 20),
            onPressed: () {},
          ),
          IconButton(
            icon: _isLoadingHeart 
              ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.red))
              : Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: _isFavorite ? Colors.red : AppColors.textSecondary,
                  size: 20,
                ),
            onPressed: _toggleHeart,
          ),
        ],
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1.0), child: Container(color: AppColors.border, height: 1.0)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Center(
                child: Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.primary, width: 2)),
                          child: const CircleAvatar(radius: 46, backgroundImage: NetworkImage('https://randomuser.me/api/portraits/women/44.jpg')),
                        ),
                        Positioned(
                          right: -4, bottom: -4,
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: const BoxDecoration(color: AppColors.surface, shape: BoxShape.circle),
                            child: const Icon(Icons.stars, color: AppColors.primary, size: 16),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('Isabelle Martin', style: TextStyle(color: AppColors.textPrimary, fontSize: 24, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    const Text('CERTIFIED WELLNESS CONCIERGE & PERSONAL CHEF', textAlign: TextAlign.center, style: TextStyle(color: AppColors.textSecondary, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star, color: AppColors.primary, size: 14),
                          const SizedBox(width: 6),
                          const Text('4.9', style: TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.bold)),
                          const SizedBox(width: 6),
                          Text('(124 Reviews)', style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              const Text('About', style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              Text('With over 12 years of experience in high-end hospitality and culinary arts, Isabelle provides a bespoke wellness experience tailored to the Society Pool community. Specializing in Mediterranean fusion and restorative physical therapy, she brings a holistic approach to resident luxury.', style: TextStyle(color: AppColors.textPrimary.withValues(alpha: 0.8), fontSize: 13, height: 1.6)),
              const SizedBox(height: 24),
              const PrimaryServiceCard(),
              const SizedBox(height: 16),
              const IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: SecondaryInfoCard(icon: Icons.spa_outlined, title: 'Wellness\nCoaching', value: '\$95/hr', isPrimaryValue: true)),
                    SizedBox(width: 16),
                    Expanded(child: SecondaryInfoCard(icon: Icons.history_toggle_off, title: 'Experience\n', value: '12+ Years', isPrimaryValue: false)),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Resident Feedback', style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.w600)),
                  if (!_showAllReviews) TextButton(
                    onPressed: () {
                      setState(() => _showAllReviews = true);
                    },
                    style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                    child: const Text('View All', style: TextStyle(color: AppColors.textSecondary, fontSize: 11, decoration: TextDecoration.underline)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const FeedbackCard(initials: 'JD', name: 'Julian D.', timeAgo: '2 DAYS AGO', rating: 5, feedback: '"Isabelle prepared an incredible 5-course dinner for our anniversary..."'),
              const FeedbackCard(initials: 'MW', name: 'Marcus W.', timeAgo: '1 WEEK AGO', rating: 4, feedback: '"Excellent wellness session. She really knows her stuff about posture and core strength."'),
              if (_showAllReviews) ...[
                const FeedbackCard(initials: 'SL', name: 'Samantha L.', timeAgo: '2 WEEKS AGO', rating: 5, feedback: '"Highly recommend Isabelle. Her meal preps saved my week."'),
                const FeedbackCard(initials: 'PT', name: 'Paul T.', timeAgo: '1 MONTH AGO', rating: 4, feedback: '"Great experience, always punctual and brings top-tier ingredients."'),
                const FeedbackCard(initials: 'ER', name: 'Elena R.', timeAgo: '1 MONTH AGO', rating: 5, feedback: '"Very professional and the wellness coaching was exactly what I needed."'),
              ],
              const SizedBox(height: 16),
              Center(
                child: TextButton.icon(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReviewSheetScreen())),
                  icon: const Icon(Icons.edit, color: AppColors.primary, size: 16),
                  label: const Text('Leave a Review', style: TextStyle(color: AppColors.primary)),
                  style: TextButton.styleFrom(side: const BorderSide(color: AppColors.primary, width: 1.5), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12)),
                ),
              ),
              const SizedBox(height: 24),
              InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: const LinearGradient(colors: [AppColors.primaryGradientStart, AppColors.primaryGradientEnd], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('CONTACT ISABELLE', style: TextStyle(color: AppColors.background, fontSize: 14, fontWeight: FontWeight.w800, letterSpacing: 1.0)),
                      SizedBox(width: 8),
                      Icon(Icons.send, color: AppColors.background, size: 16),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 48), 
            ],
          ),
        ),
      ),
    );
  }
}
