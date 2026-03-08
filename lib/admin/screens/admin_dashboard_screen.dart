import 'package:flutter/material.dart';
import 'package:whipx/admin/widgets/admin_layout.dart';
import 'package:whipx/theme/whipx_theme.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      title: 'Dashboard',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Overview',
            style: TextStyle(
              color: WhipxColors.whiteWithOpacity(0.6),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _StatCard(
                title: 'Pending studios',
                value: '0',
                icon: Icons.pending_actions_rounded,
              ),
              const SizedBox(width: 20),
              _StatCard(
                title: 'Total studios',
                value: '0',
                icon: Icons.store_rounded,
              ),
              const SizedBox(width: 20),
              _StatCard(
                title: 'Bookings today',
                value: '0',
                icon: Icons.calendar_today_rounded,
              ),
            ],
          ),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: WhipxColors.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: WhipxColors.whiteWithOpacity(0.06)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Quick actions',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Go to Pending studios to review and approve new studio applications.',
                  style: TextStyle(
                    color: WhipxColors.whiteWithOpacity(0.6),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: WhipxColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: WhipxColors.whiteWithOpacity(0.06)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: WhipxColors.accent, size: 28),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                color: WhipxColors.whiteWithOpacity(0.6),
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
