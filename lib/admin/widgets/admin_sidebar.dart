import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whipx/admin/admin_auth_scope.dart';
import 'package:whipx/theme/whipx_theme.dart';

class AdminSidebar extends StatelessWidget {
  const AdminSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;

    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: WhipxColors.appBar,
        border: Border(
          right: BorderSide(color: WhipxColors.whiteWithOpacity(0.06)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Whipx',
              style: TextStyle(
                color: WhipxColors.accent,
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Admin',
              style: TextStyle(
                color: WhipxColors.whiteWithOpacity(0.5),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 32),
          _NavItem(
            icon: Icons.dashboard_rounded,
            label: 'Dashboard',
            isSelected: path == '/admin/dashboard',
            onTap: () => context.go('/admin/dashboard'),
          ),
          _NavItem(
            icon: Icons.pending_actions_rounded,
            label: 'Pending studios',
            isSelected: path == '/admin/studios/pending',
            onTap: () => context.go('/admin/studios/pending'),
          ),
          _NavItem(
            icon: Icons.store_rounded,
            label: 'All studios',
            isSelected: path == '/admin/studios/all',
            onTap: () => context.go('/admin/studios/all'),
          ),
          const Spacer(),
          _NavItem(
            icon: Icons.logout_rounded,
            label: 'Logout',
            isSelected: false,
            onTap: () {
              AdminAuthScope.of(context).loggedIn.value = false;
              context.go('/admin/login');
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? WhipxColors.accentWithOpacity(0.15)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: isSelected
                  ? Border.all(color: WhipxColors.accentWithOpacity(0.4))
                  : null,
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 22,
                  color: isSelected
                      ? WhipxColors.accent
                      : WhipxColors.whiteWithOpacity(0.6),
                ),
                const SizedBox(width: 14),
                Text(
                  label,
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : WhipxColors.whiteWithOpacity(0.8),
                    fontSize: 15,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
