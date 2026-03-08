import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whipx/theme/whipx_theme.dart';
import 'package:whipx/utils/interaction_utils.dart';

class BookingConfirmationScreen extends StatefulWidget {
  final String studio;
  final String service;
  final String date;
  final String time;

  const BookingConfirmationScreen({
    super.key,
    required this.studio,
    required this.service,
    required this.date,
    required this.time,
  });

  @override
  State<BookingConfirmationScreen> createState() =>
      _BookingConfirmationScreenState();
}

class _BookingConfirmationScreenState extends State<BookingConfirmationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    HapticFeedback.mediumImpact();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _scale = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
    _controller.forward();

    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _confettiController.play();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _confettiController.dispose();
    super.dispose();
  }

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
          Positioned.fill(
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              emissionFrequency: 0.05,
              numberOfParticles: 18,
              maxBlastForce: 22,
              minBlastForce: 8,
              gravity: 0.15,
              colors: const [
                WhipxColors.accent,
                Colors.white,
                Color(0xFFFF6B4A),
              ],
              strokeWidth: 0,
            ),
          ),
          IgnorePointer(
            child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ScaleTransition(
                  scale: _scale,
                  child: Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          WhipxColors.accent,
                          WhipxColors.accentWithOpacity(0.85),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: WhipxColors.accentWithOpacity(0.5),
                          blurRadius: 24,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      size: 52,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'You\'re all set!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Booking confirmed',
                  style: TextStyle(
                    color: WhipxColors.whiteWithOpacity(0.7),
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  '${widget.studio} • ${widget.service}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: WhipxColors.whiteWithOpacity(0.8),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${widget.date} at ${widget.time}',
                  style: TextStyle(
                    color: WhipxColors.whiteWithOpacity(0.6),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 28,
            child: PressableScale(
              enableHaptics: true,
              onTap: () {
                Navigator.popUntil(context, (r) => r.isFirst);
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
                  borderRadius: BorderRadius.circular(16),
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
                  'Back to Home',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
