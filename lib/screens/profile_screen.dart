import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whipx/screens/login_screen.dart';
import 'package:whipx/theme/whipx_theme.dart';
import 'package:whipx/utils/interaction_utils.dart';
import 'package:whipx/widgets/glass_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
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
            top: -60,
            right: -60,
            child: Container(
              width: 180,
              height: 180,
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
          CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: WhipxColors.appBar,
                elevation: 0,
                title: const Text(
                  'Profile',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _profileHeader(),
                    const SizedBox(height: 24),
                    _section(
                      title: 'Account',
                      items: [
                        _tile(
                          icon: Icons.calendar_today_rounded,
                          title: 'My Bookings',
                          onTap: () => HapticFeedback.selectionClick(),
                        ),
                        _tile(
                          icon: Icons.inventory_2_rounded,
                          title: 'My Packages',
                          onTap: () => HapticFeedback.selectionClick(),
                        ),
                        _tile(
                          icon: Icons.receipt_long_rounded,
                          title: 'Payment History',
                          onTap: () => HapticFeedback.selectionClick(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _section(
                      title: 'Preferences',
                      items: [
                        _tile(
                          icon: Icons.notifications_none_rounded,
                          title: 'Notifications',
                          onTap: () => HapticFeedback.selectionClick(),
                        ),
                        _tile(
                          icon: Icons.support_agent_rounded,
                          title: 'Support',
                          onTap: () => HapticFeedback.selectionClick(),
                        ),
                        _tile(
                          icon: Icons.info_outline_rounded,
                          title: 'About Whipx',
                          onTap: () => HapticFeedback.selectionClick(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    _logoutTile(context),
                    const SizedBox(height: 24),
                  ]),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _profileHeader() {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      borderRadius: 22,
      blur: false,
      child: Row(
        children: [
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  WhipxColors.accent,
                  WhipxColors.accentWithOpacity(0.8),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: WhipxColors.accentWithOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: const Text(
              'A',
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Aaryan',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'test@whipx.com',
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
              color: WhipxColors.accentWithOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: WhipxColors.accentWithOpacity(0.3),
                width: 1,
              ),
            ),
            child: const Text(
              'Verified',
              style: TextStyle(
                color: WhipxColors.accent,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _section({required String title, required List<Widget> items}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: WhipxColors.whiteWithOpacity(0.5),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        GlassCard(
          padding: EdgeInsets.zero,
          borderRadius: 22,
          blur: false,
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _tile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: WhipxColors.accent, size: 22),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: WhipxColors.whiteWithOpacity(0.4),
      ),
    );
  }

  Widget _logoutTile(BuildContext context) {
    return PressableScale(
      enableHaptics: true,
      onTap: () {
        HapticFeedback.mediumImpact();
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (_) => false,
        );
      },
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.redAccent.withOpacity(0.6),
            width: 1,
          ),
        ),
        alignment: Alignment.center,
        child: const Text(
          'Logout',
          style: TextStyle(
            color: Colors.redAccent,
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
