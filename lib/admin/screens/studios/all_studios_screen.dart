import 'package:flutter/material.dart';
import 'package:whipx/admin/widgets/admin_layout.dart';
import 'package:whipx/theme/whipx_theme.dart';

class AllStudiosScreen extends StatelessWidget {
  const AllStudiosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final studios = _mockStudios();

    return AdminLayout(
      title: 'All studios',
      child: studios.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 60),
                child: Text(
                  'No studios yet',
                  style: TextStyle(
                    color: WhipxColors.whiteWithOpacity(0.6),
                    fontSize: 16,
                  ),
                ),
              ),
            )
          : ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: studios.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final s = studios[index];
                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: WhipxColors.card,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: WhipxColors.whiteWithOpacity(0.06)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              s.address,
                              style: TextStyle(
                                color: WhipxColors.whiteWithOpacity(0.6),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: s.status == 'approved'
                              ? WhipxColors.accentWithOpacity(0.2)
                              : WhipxColors.whiteWithOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          s.status,
                          style: TextStyle(
                            color: s.status == 'approved'
                                ? WhipxColors.accent
                                : WhipxColors.whiteWithOpacity(0.7),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  static List<_StudioRow> _mockStudios() {
    return [
      _StudioRow(name: 'Elite Auto Detailing', address: 'Dharampeth, Nagpur', status: 'approved'),
      _StudioRow(name: 'Prime Shine Studio', address: 'Civil Lines, Nagpur', status: 'approved'),
    ];
  }
}

class _StudioRow {
  _StudioRow({
    required this.name,
    required this.address,
    required this.status,
  });

  final String name;
  final String address;
  final String status;
}
