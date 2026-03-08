import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:whipx/admin/widgets/admin_layout.dart';
import 'package:whipx/theme/whipx_theme.dart';

class PendingStudiosScreen extends StatelessWidget {
  const PendingStudiosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      title: 'Pending studios',
      child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('studios')
            .where('status', isEqualTo: 'pending')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: SizedBox(
                height: 28,
                width: 28,
                child: CircularProgressIndicator(strokeWidth: 2.4),
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Failed to load pending studios',
                style: TextStyle(
                  color: WhipxColors.whiteWithOpacity(0.7),
                ),
              ),
            );
          }

          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) {
            return const _EmptyState();
          }

          final pending = docs.map((doc) {
            final data = doc.data();
            final createdAt = data['createdAt'];
            return _PendingStudio(
              id: doc.id,
              name: (data['name'] ?? '') as String,
              address: (data['address'] ?? '') as String,
              ownerName: (data['ownerName'] ?? '') as String,
              services:
                  (data['services'] as List<dynamic>?)?.cast<String>() ?? const [],
              appliedAt: _formatDate(createdAt),
            );
          }).toList();

          return ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: pending.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final s = pending[index];
              return _PendingStudioCard(
                id: s.id,
                name: s.name,
                address: s.address,
                ownerName: s.ownerName,
                services: s.services,
                appliedAt: s.appliedAt,
              );
            },
          );
        },
      ),
    );
  }
}

class _PendingStudio {
  _PendingStudio({
    required this.id,
    required this.name,
    required this.address,
    required this.ownerName,
    required this.services,
    required this.appliedAt,
  });

  final String id;
  final String name;
  final String address;
  final String ownerName;
  final List<String> services;
  final String appliedAt;
}

String _formatDate(dynamic createdAt) {
  if (createdAt is Timestamp) {
    final d = createdAt.toDate();
    return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
  }
  return '';
}

class _PendingStudioCard extends StatelessWidget {
  const _PendingStudioCard({
    required this.id,
    required this.name,
    required this.address,
    required this.ownerName,
    required this.services,
    required this.appliedAt,
  });

  final String id;
  final String name;
  final String address;
  final String ownerName;
  final List<String> services;
  final String appliedAt;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: WhipxColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: WhipxColors.whiteWithOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      address,
                      style: TextStyle(
                        color: WhipxColors.whiteWithOpacity(0.6),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Owner: $ownerName · Applied $appliedAt',
                      style: TextStyle(
                        color: WhipxColors.whiteWithOpacity(0.5),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: services
                          .map(
                            (e) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: WhipxColors.accentWithOpacity(0.15),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                e,
                                style: const TextStyle(
                                  color: WhipxColors.accent,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      HapticFeedback.selectionClick();
                      context.go('/admin/studios/$id');
                    },
                    icon: const Icon(Icons.visibility_rounded, size: 18),
                    label: const Text('Review'),
                    style: TextButton.styleFrom(
                      foregroundColor: WhipxColors.accent,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 60),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle_outline_rounded,
              size: 64,
              color: WhipxColors.whiteWithOpacity(0.3),
            ),
            const SizedBox(height: 20),
            Text(
              'No pending applications',
              style: TextStyle(
                color: WhipxColors.whiteWithOpacity(0.7),
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'New studio applications will appear here.',
              style: TextStyle(
                color: WhipxColors.whiteWithOpacity(0.5),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
