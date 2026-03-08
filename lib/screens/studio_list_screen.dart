import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whipx/data/studios.dart';
import 'package:whipx/screens/studio_detail_screen.dart';
import 'package:whipx/theme/whipx_theme.dart';
import 'package:whipx/utils/app_route.dart';
import 'package:whipx/utils/interaction_utils.dart';

class StudioListScreen extends StatefulWidget {
  final String service;
  final String mode;

  const StudioListScreen({
    super.key,
    required this.service,
    required this.mode,
  });

  @override
  State<StudioListScreen> createState() => _StudioListScreenState();
}

class _StudioListScreenState extends State<StudioListScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filteredStudios = studios.where((studio) {
      final name = studio['name'].toString().toLowerCase();
      return name.contains(_query.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: WhipxColors.appBar,
        elevation: 0,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: TextField(
            onChanged: (value) {
              HapticFeedback.selectionClick();
              setState(() => _query = value);
            },
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Search studios',
              hintStyle: TextStyle(color: WhipxColors.whiteWithOpacity(0.4)),
              prefixIcon: Icon(Icons.search_rounded, color: WhipxColors.whiteWithOpacity(0.4)),
              filled: true,
              fillColor: WhipxColors.card,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
            ),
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
            top: -40,
            right: -40,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    WhipxColors.accentWithOpacity(0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          filteredStudios.isEmpty
              ? const _EmptyState()
              : RefreshIndicator(
                  onRefresh: () async {
                    HapticFeedback.mediumImpact();
                    await Future.delayed(const Duration(milliseconds: 700));
                  },
                  color: WhipxColors.accent,
                  backgroundColor: WhipxColors.card,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredStudios.length,
                    itemBuilder: (context, index) {
                      final studio = filteredStudios[index];
                      return _StaggeredStudioCard(
                        index: index,
                        studio: studio,
                        service: widget.service,
                        mode: widget.mode,
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }
}

class _StaggeredStudioCard extends StatefulWidget {
  final int index;
  final Map<String, dynamic> studio;
  final String service;
  final String mode;

  const _StaggeredStudioCard({
    required this.index,
    required this.studio,
    required this.service,
    required this.mode,
  });

  @override
  State<_StaggeredStudioCard> createState() => _StaggeredStudioCardState();
}

class _StaggeredStudioCardState extends State<_StaggeredStudioCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    Future.delayed(Duration(milliseconds: 50 * widget.index), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: _StudioCard(
          studio: widget.studio,
          service: widget.service,
          mode: widget.mode,
        ),
      ),
    );
  }
}

class _StudioCard extends StatelessWidget {
  final Map<String, dynamic> studio;
  final String service;
  final String mode;

  const _StudioCard({
    required this.studio,
    required this.service,
    required this.mode,
  });

  @override
  Widget build(BuildContext context) {
    final name = studio['name'] as String? ?? '';
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return PressableScale(
      enableHaptics: true,
      onTap: () {
        Navigator.push(
          context,
          AppRoute.page(StudioDetailScreen(studio: studio, service: service)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: WhipxColors.card.withOpacity(0.9),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: WhipxColors.whiteWithOpacity(0.06),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  margin: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        WhipxColors.accentWithOpacity(0.35),
                        WhipxColors.accentWithOpacity(0.15),
                      ],
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    initial,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 14, right: 14, bottom: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            if (studio['verified'] == true)
                              Icon(
                                Icons.verified_rounded,
                                color: WhipxColors.accent,
                                size: 18,
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          studio['address'] ?? '',
                          style: TextStyle(
                            color: WhipxColors.whiteWithOpacity(0.6),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.star_rounded, size: 14, color: WhipxColors.accent),
                            const SizedBox(width: 4),
                            Text(
                              '${studio['rating']} (${studio['reviews']})',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (studio['tag'] != null)
                              _TagChip(text: studio['tag'].toString()),
                            const Spacer(),
                            Text(
                              studio['price'] ?? '',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          mode == 'Doorstep'
                              ? 'Doorstep service available'
                              : 'Visit studio',
                          style: TextStyle(
                            color: WhipxColors.whiteWithOpacity(0.4),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String text;

  const _TagChip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: WhipxColors.accentWithOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: WhipxColors.accent,
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 56,
            color: WhipxColors.whiteWithOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'No studios found',
            style: TextStyle(
              color: WhipxColors.whiteWithOpacity(0.6),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
