import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whipx/screens/main_screen.dart';
import 'package:whipx/theme/whipx_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;
  late Animation<double> _shake;

  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();

  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  bool _error = false;
  bool _loading = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _shake = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticIn));

    _controller.forward();
  }

  void _login() async {
    if (_loading) return;

    setState(() {
      _error = false;
      _loading = true;
    });

    HapticFeedback.mediumImpact();
    await Future.delayed(const Duration(milliseconds: 600));

    final email = _emailCtrl.text.trim();
    final pass = _passwordCtrl.text.trim();

    final valid =
        (email == 'test@whipx.com' || email == '9999999999') &&
        pass == 'whipx123';

    if (!valid) {
      HapticFeedback.lightImpact();
      setState(() {
        _error = true;
        _loading = false;
      });
      return;
    }

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => const MainScreen(showWelcome: true),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Gradient background
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0A0A0A),
                  Color(0xFF0D0A0B),
                  Color(0xFF080808),
                ],
              ),
            ),
          ),
          // Decorative glow orbs
          Positioned(
            top: -80,
            right: -80,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    WhipxColors.accentWithOpacity(0.15),
                    WhipxColors.accentWithOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 120,
            left: -100,
            child: Container(
              width: 200,
              height: 200,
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
          // Main content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: FadeTransition(
                opacity: _fade,
                child: SlideTransition(
                  position: _slide,
                  child: SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: MediaQuery.of(context).size.height -
                            MediaQuery.of(context).padding.top -
                            MediaQuery.of(context).padding.bottom,
                      ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 48),

                        // Logo & tagline
                        Center(
                          child: Column(
                            children: [
                              ShaderMask(
                                shaderCallback: (bounds) => LinearGradient(
                                  colors: [
                                    WhipxColors.accent,
                                    WhipxColors.accentWithOpacity(0.85),
                                  ],
                                ).createShader(bounds),
                                child: const Text(
                                  'Whipx',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 42,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 2,
                                    height: 1.1,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Premium car care, simplified',
                                style: TextStyle(
                                  color: WhipxColors.whiteWithOpacity(0.5),
                                  fontSize: 15,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 44),

                        // Glass-style form card
                        ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                              child: Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: WhipxColors.surface.withOpacity(0.85),
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: WhipxColors.whiteWithOpacity(0.06),
                                  width: 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.4),
                                    blurRadius: 24,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    'Welcome back',
                                    style: TextStyle(
                                      color: WhipxColors.whiteWithOpacity(0.9),
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Sign in to continue',
                                    style: TextStyle(
                                      color: WhipxColors.whiteWithOpacity(0.45),
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 28),

                                  _inputField(
                                    controller: _emailCtrl,
                                    hint: 'Phone or Email',
                                    focus: _emailFocus,
                                    icon: Icons.email_outlined,
                                  ),
                                  const SizedBox(height: 16),

                                  _inputField(
                                    controller: _passwordCtrl,
                                    hint: 'Password',
                                    focus: _passwordFocus,
                                    obscure: true,
                                    icon: Icons.lock_outline_rounded,
                                  ),

                                  if (_error) ...[
                                    const SizedBox(height: 12),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.error_outline_rounded,
                                          size: 16,
                                          color: Colors.redAccent.withOpacity(0.9),
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            'Invalid credentials. Try test@whipx.com / whipx123',
                                            style: TextStyle(
                                              color: Colors.redAccent.withOpacity(0.9),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],

                                  const SizedBox(height: 28),

                                  // Continue button
                                  Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: _login,
                                      borderRadius: BorderRadius.circular(16),
                                      child: AnimatedScale(
                                        scale: _loading ? 0.98 : 1,
                                        duration: const Duration(milliseconds: 120),
                                        child: AnimatedContainer(
                                          duration: const Duration(milliseconds: 200),
                                          height: 56,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: _loading
                                                  ? [WhipxColors.accentWithOpacity(0.8), WhipxColors.accentWithOpacity(0.7)]
                                                  : [WhipxColors.accent, WhipxColors.accentWithOpacity(0.9)],
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                            ),
                                            borderRadius: BorderRadius.circular(16),
                                            boxShadow: [
                                              BoxShadow(
                                                color: WhipxColors.accentWithOpacity(0.35),
                                                blurRadius: _loading ? 8 : 16,
                                                offset: const Offset(0, 6),
                                              ),
                                            ],
                                          ),
                                          alignment: Alignment.center,
                                          child: _loading
                                              ? const SizedBox(
                                                  height: 24,
                                                  width: 24,
                                                  child: CircularProgressIndicator(
                                                    strokeWidth: 2.5,
                                                    color: Colors.white,
                                                  ),
                                                )
                                              : const Text(
                                                  'Continue',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w600,
                                                    letterSpacing: 0.5,
                                                  ),
                                                ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Skip for now
                        Center(
                          child: TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const MainScreen()),
                              );
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: WhipxColors.whiteWithOpacity(0.5),
                            ),
                            child: const Text(
                              'Skip for now',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),
                      ],
                    ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required FocusNode focus,
    required IconData icon,
    bool obscure = false,
  }) {
    return AnimatedBuilder(
      animation: _shake,
      builder: (context, child) {
        final dx = _error ? 8 * (_shake.value - 0.5) : 0.0;
        return Transform.translate(offset: Offset(dx, 0), child: child!);
      },
      child: TextField(
        controller: controller,
        focusNode: focus,
        obscureText: obscure,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: WhipxColors.whiteWithOpacity(0.35),
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: Icon(
            icon,
            size: 22,
            color: WhipxColors.whiteWithOpacity(0.4),
          ),
          filled: true,
          fillColor: WhipxColors.surfaceVariant,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 18,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: WhipxColors.whiteWithOpacity(0.06),
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: WhipxColors.accent,
              width: 1.5,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: Colors.redAccent.withOpacity(0.6),
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}
