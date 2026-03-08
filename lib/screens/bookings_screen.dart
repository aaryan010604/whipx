import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whipx/theme/whipx_theme.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: WhipxColors.appBar,
        elevation: 0,
        title: const Text(
          'My Bookings',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: WhipxColors.accent,
          labelColor: Colors.white,
          unselectedLabelColor: WhipxColors.whiteWithOpacity(0.5),
          tabs: const [
            Tab(text: 'Upcoming'),
            Tab(text: 'Past'),
          ],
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
          TabBarView(
            controller: _tabController,
            children: [
              _EmptyBookingsState(
                title: 'No upcoming bookings',
                subtitle: 'Your future bookings will appear here',
                ctaLabel: 'Book a service',
                onCtaTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Switch to Home tab to book'),
                      backgroundColor: WhipxColors.card,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
              ),
              _EmptyBookingsState(
                title: 'No past bookings',
                subtitle: 'Completed bookings will appear here',
                ctaLabel: 'Explore services',
                onCtaTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Switch to Home tab to explore'),
                      backgroundColor: WhipxColors.card,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyBookingsState extends StatelessWidget {
  final String title;
  final String subtitle;
  final String ctaLabel;
  final VoidCallback onCtaTap;

  const _EmptyBookingsState({
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
    required this.onCtaTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                color: WhipxColors.card,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: WhipxColors.whiteWithOpacity(0.06),
                  width: 1,
                ),
              ),
              child: Icon(
                Icons.calendar_today_rounded,
                color: WhipxColors.accent,
                size: 36,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: WhipxColors.whiteWithOpacity(0.6),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 28),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  HapticFeedback.mediumImpact();
                  onCtaTap();
                },
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  decoration: BoxDecoration(
                    color: WhipxColors.accentWithOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: WhipxColors.accentWithOpacity(0.4),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    ctaLabel,
                    style: const TextStyle(
                      color: WhipxColors.accent,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
