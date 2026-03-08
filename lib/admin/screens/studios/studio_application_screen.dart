import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:whipx/admin/widgets/admin_layout.dart';
import 'package:whipx/theme/whipx_theme.dart';

class StudioApplicationScreen extends StatelessWidget {
  const StudioApplicationScreen({
    super.key,
    required this.studioId,
  });

  final String studioId;

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      title: 'Studio application',
      child: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('studios')
            .doc(studioId)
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

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return Center(
              child: Text(
                'Studio not found',
                style: TextStyle(
                  color: WhipxColors.whiteWithOpacity(0.7),
                  fontSize: 16,
                ),
              ),
            );
          }

          final data = snapshot.data!.data()!;
          final services =
              (data['services'] as List<dynamic>?)?.cast<String>() ?? const [];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextButton.icon(
                  onPressed: () => context.go('/admin/studios/pending'),
                  icon: const Icon(Icons.arrow_back_rounded, size: 18),
                  label: const Text('Back to pending'),
                  style: TextButton.styleFrom(
                    foregroundColor: WhipxColors.whiteWithOpacity(0.8),
                  ),
                ),
              ),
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
                    _DetailRow(
                      label: 'Studio name',
                      value: (data['name'] ?? '') as String,
                    ),
                    _DetailRow(
                      label: 'Owner',
                      value: (data['ownerName'] ?? '') as String,
                    ),
                    _DetailRow(
                      label: 'Email',
                      value: (data['email'] ?? '') as String,
                    ),
                    _DetailRow(
                      label: 'Phone',
                      value: (data['phone'] ?? '') as String,
                    ),
                    _DetailRow(
                      label: 'Address',
                      value: (data['address'] ?? '') as String,
                    ),
                    _DetailRow(
                      label: 'City',
                      value: (data['city'] ?? '') as String,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Services',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: services
                          .map(
                            (e) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: WhipxColors.accentWithOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                e,
                                style: const TextStyle(
                                  color: WhipxColors.accent,
                                  fontSize: 13,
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
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        HapticFeedback.mediumImpact();
                        _reject(context);
                      },
                      icon: const Icon(Icons.close_rounded, size: 20),
                      label: const Text('Reject'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.redAccent,
                        side: BorderSide(
                          color: Colors.redAccent.withOpacity(0.6),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        HapticFeedback.mediumImpact();
                        _approve(context);
                      },
                      icon: const Icon(Icons.check_rounded, size: 20),
                      label: const Text('Approve'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: WhipxColors.accent,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _approve(BuildContext context) async {
    try {
      await FirebaseFirestore.instance.collection('studios').doc(studioId).update({
        'status': 'approved',
        'verified': true,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Studio approved'),
          backgroundColor: WhipxColors.card,
          behavior: SnackBarBehavior.floating,
        ),
      );
      context.go('/admin/studios/pending');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Failed to approve studio'),
          backgroundColor: WhipxColors.card,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _reject(BuildContext context) async {
    try {
      await FirebaseFirestore.instance.collection('studios').doc(studioId).update({
        'status': 'rejected',
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Studio rejected'),
          backgroundColor: WhipxColors.card,
          behavior: SnackBarBehavior.floating,
        ),
      );
      context.go('/admin/studios/pending');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Failed to reject studio'),
          backgroundColor: WhipxColors.card,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                color: WhipxColors.whiteWithOpacity(0.5),
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
