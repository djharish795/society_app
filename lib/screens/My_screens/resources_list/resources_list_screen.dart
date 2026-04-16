import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/custom_filter_chip.dart';
import '../../../widgets/resource_card.dart';
import '../resource_detail/resource_detail_screen.dart';
import '../create_listing/create_listing_screen.dart';

class ResourcesListScreen extends StatelessWidget {
  const ResourcesListScreen({super.key});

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
          icon: const Icon(Icons.menu, color: AppColors.primary),
          onPressed: () {},
        ),
        title: const Text(
          'RESOURCES',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
        actions: [
          IconButton(
             icon: const Icon(Icons.notifications_none, color: AppColors.textSecondary, size: 22),
            onPressed: () {},
          ),
           Padding(
            padding: const EdgeInsets.only(right: 20.0, left: 8.0),
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.textSecondary.withValues(alpha: 0.3), width: 1.5),
                ),
                child: const CircleAvatar(
                  radius: 12,
                  backgroundImage: NetworkImage('https://randomuser.me/api/portraits/women/44.jpg'),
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
              // Search Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const TextField(
                  style: TextStyle(color: AppColors.textPrimary, fontSize: 13),
                  decoration: InputDecoration(
                    icon: Icon(Icons.search, color: AppColors.textSecondary, size: 18),
                    hintText: 'Search resources or services...',
                    hintStyle: TextStyle(color: AppColors.textHint, fontSize: 12),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              // Chips Row using our previously made CustomFilterChip
              const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    CustomFilterChip(label: 'All', isSelected: true),
                    CustomFilterChip(label: 'Amenities', isSelected: false),
                    CustomFilterChip(label: 'Services', isSelected: false),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Header
               const Text(
                'COLLECTION',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Available Perks',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '24 Items Found',
                    style: TextStyle(
                      color: AppColors.textSecondary.withValues(alpha: 0.8),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Cards List
              ResourceCard(
                imageUrl: 'https://images.unsplash.com/photo-1576013551627-0cc20b96c2a7?q=80&w=800&auto=format&fit=crop',
                title: 'Zenith Rooftop Pool',
                description: 'Book a private cabana or a solo swim session with panoramic views.',
                priceMain: '\$45.00',
                 priceSub: '/ hour',
                status: ResourceStatus.available,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ResourceDetailScreen())),
              ),
              ResourceCard(
                imageUrl: 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?auto=format&fit=crop&w=800&q=80',
                title: 'Iron Haven Gym',
                description: 'State-of-the-art equipment with personal biometric tracking integration.',
                priceMain: 'Included',
                priceSub: '/ Monthly',
                status: ResourceStatus.available,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ResourceDetailScreen())),
              ),
              ResourceCard(
                imageUrl: 'https://images.unsplash.com/photo-1556910103-1c02745aae4d?auto=format&fit=crop&w=800&q=80',
                title: 'Culinary Studio',
                description: 'A professional-grade kitchen for intimate dinners or guest chefs.',
                priceMain: '\$120.00',
                priceSub: '/ event',
                status: ResourceStatus.reserved,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ResourceDetailScreen())),
              ),
              ResourceCard(
                imageUrl: 'https://images.unsplash.com/photo-1626806819282-2c1dc01a5e0c?q=80&w=800&auto=format&fit=crop',
                title: 'Premium Valet Laundry',
                description: 'Sustainable dry cleaning and fabric care with doorstep delivery.',
                priceMain: 'Variable',
                priceSub: '/ weight',
                status: ResourceStatus.occupied,
                onTap: () {},
              ),

              const SizedBox(height: 100), // Fab space
            ],
          ),
        ),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 16,
              spreadRadius: 4,
            ),
          ],
        ),
        child: FloatingActionButton(
          heroTag: null,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CreateListingScreen()),
            );
          },
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: AppColors.primary,
          child: const Icon(Icons.add, color: AppColors.background, size: 28),
        ),
      ),
    );
  }
}
