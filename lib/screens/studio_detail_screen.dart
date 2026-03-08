import 'package:flutter/material.dart';
import 'package:whipx/screens/booking_screen.dart';
import 'package:whipx/theme/whipx_theme.dart';
import 'package:whipx/utils/app_route.dart';
import 'package:whipx/utils/interaction_utils.dart';
import 'package:whipx/widgets/glass_card.dart';

class StudioDetailScreen extends StatelessWidget {
  final Map<String, dynamic> studio;
  final String service;

  const StudioDetailScreen({
    super.key,
    required this.studio,
    required this.service,
  });

  static const _reviews = [
    ('Aaryan', 5, 'Excellent detailing quality.'),
    ('Rohit', 4, 'Very professional service.'),
    ('Sneha', 5, 'Loved the finish!'),
  ];

  @override
  Widget build(BuildContext context) {
    final name = studio['name'] as String? ?? '';
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';
    final reviewCount = studio['reviews'] ?? _reviews.length;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: WhipxColors.appBar,
        elevation: 0,
        title: Text(
          name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0A0A0A),
                  Color(0xFF080808),
                ],
              ),
            ),
          ),
          Positioned(
            top: -50,
            right: -50,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    WhipxColors.accentWithOpacity(0.1),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          WhipxColors.accentWithOpacity(0.4),
                          WhipxColors.accentWithOpacity(0.15),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: WhipxColors.accentWithOpacity(0.2),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      initial,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(Icons.star_rounded, color: WhipxColors.accent, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              '${studio['rating']} (${studio['reviews']} reviews)',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (studio['verified'] == true)
                              Icon(Icons.verified_rounded, color: WhipxColors.accent, size: 18),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          studio['address'] ?? '',
                          style: TextStyle(
                            color: WhipxColors.whiteWithOpacity(0.6),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              GlassCard(
                padding: const EdgeInsets.all(16),
                borderRadius: 16,
                blur: false,
                child: Row(
                  children: [
                    Icon(Icons.build_rounded, color: WhipxColors.accent),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        service,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Text(
                      studio['price'] ?? '',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Why choose this studio?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              _whyPoint('Certified professionals'),
              _whyPoint('Premium products & tools'),
              _whyPoint('Trusted by Whipx'),
              _whyPoint('High customer satisfaction'),
              const SizedBox(height: 24),
              const Text(
                'Location',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                height: 160,
                decoration: BoxDecoration(
                  color: WhipxColors.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: WhipxColors.whiteWithOpacity(0.06),
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Icon(Icons.map_rounded, color: WhipxColors.accent, size: 40),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Customer reviews',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'See all $reviewCount reviews',
                    style: TextStyle(
                      color: WhipxColors.accent,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ..._reviews.map(
                (r) => _reviewTile(r.$1, r.$2, r.$3),
              ),
              const SizedBox(height: 120),
            ],
          ),
        ],
      ),
      bottomSheet: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: PressableScale(
            enableHaptics: true,
            onTap: () {
              Navigator.push(
                context,
                AppRoute.page(BookingScreen(studio: studio, service: service)),
              );
            },
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    WhipxColors.accent,
                    WhipxColors.accentWithOpacity(0.9),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: WhipxColors.accentWithOpacity(0.35),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Text(
                'Book Now',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _whyPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle_rounded, color: WhipxColors.accent, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _reviewTile(String name, int rating, String comment) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: WhipxColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: WhipxColors.whiteWithOpacity(0.06),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Row(
                children: List.generate(
                  rating,
                  (_) => Icon(Icons.star_rounded, size: 14, color: WhipxColors.accent),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            comment,
            style: TextStyle(
              color: WhipxColors.whiteWithOpacity(0.6),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
