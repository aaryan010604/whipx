import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whipx/screens/booking_confirmation_screen.dart';
import 'package:whipx/theme/whipx_theme.dart';
import 'package:whipx/utils/interaction_utils.dart';
import 'package:whipx/widgets/app_bar.dart';
import 'package:whipx/widgets/glass_card.dart';

class BookingScreen extends StatefulWidget {
  final Map<String, dynamic> studio;
  final String service;

  const BookingScreen({super.key, required this.studio, required this.service});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen>
    with SingleTickerProviderStateMixin {
  int selectedDateIndex = 0;
  String? selectedTime;
  bool _isConfirming = false;
  bool _showValidationError = false;

  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  final List<DateTime> dates = List.generate(
    7,
    (i) => DateTime.now().add(Duration(days: i)),
  );

  final List<String> timeSlots = [
    '10:00 AM',
    '11:30 AM',
    '01:00 PM',
    '03:00 PM',
    '05:00 PM',
    '07:00 PM',
  ];

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
    );
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _confirmBooking() async {
    if (_isConfirming) return;

    if (selectedTime == null) {
      HapticFeedback.heavyImpact();
      setState(() => _showValidationError = true);
      _shakeController.forward(from: 0).then((_) => _shakeController.reset());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please select a time slot'),
          backgroundColor: WhipxColors.card,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() {
      _showValidationError = false;
      _isConfirming = true;
    });

    HapticFeedback.mediumImpact();
    await Future.delayed(const Duration(milliseconds: 500));

    final date = dates[selectedDateIndex];
    final formattedDate = '${date.day}/${date.month}/${date.year}';

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => BookingConfirmationScreen(
          studio: widget.studio['name'] ?? '',
          service: widget.service,
          date: formattedDate,
          time: selectedTime!,
        ),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final date = dates[selectedDateIndex];
    final formattedDate = '${date.day}/${date.month}/${date.year}';

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: whipxAppBar(),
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
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.studio['name'] ?? '',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.service,
                  style: TextStyle(
                    color: WhipxColors.whiteWithOpacity(0.6),
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Select Date',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 90,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: dates.length,
                    itemBuilder: (context, index) {
                      final d = dates[index];
                      final isSelected = index == selectedDateIndex;
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() => selectedDateIndex = index);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(right: 12),
                          width: 70,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? WhipxColors.accent
                                : WhipxColors.card,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: isSelected
                                  ? WhipxColors.accent
                                  : WhipxColors.whiteWithOpacity(0.06),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _weekday(d),
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : WhipxColors.whiteWithOpacity(0.6),
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                d.day.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Select Time',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                AnimatedBuilder(
                  animation: _shakeAnimation,
                  builder: (context, child) {
                    final offset = _showValidationError
                        ? 6 * (_shakeAnimation.value - 0.5)
                        : 0.0;
                    return Transform.translate(
                      offset: Offset(offset, 0),
                      child: child,
                    );
                  },
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: timeSlots.map((time) {
                      final isSelected = selectedTime == time;
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() {
                            selectedTime = time;
                            _showValidationError = false;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? WhipxColors.accent
                                : WhipxColors.card,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: isSelected
                                  ? WhipxColors.accent
                                  : WhipxColors.whiteWithOpacity(0.06),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                time,
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.white70,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              if (isSelected) ...[
                                const SizedBox(width: 6),
                                Icon(
                                  Icons.check_circle_rounded,
                                  size: 16,
                                  color: Colors.white.withOpacity(0.9),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 28),
                GlassCard(
                  padding: const EdgeInsets.all(18),
                  borderRadius: 18,
                  blur: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Booking summary',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _summaryRow('Studio', widget.studio['name'] ?? ''),
                      _summaryRow('Service', widget.service),
                      _summaryRow('Date', formattedDate),
                      _summaryRow(
                        'Time',
                        selectedTime ?? 'Select a time',
                        dim: selectedTime == null,
                      ),
                      const SizedBox(height: 12),
                      const Divider(color: Colors.white12, height: 1),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total',
                            style: TextStyle(
                              color: WhipxColors.whiteWithOpacity(0.7),
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            widget.studio['price'] ?? '',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
      bottomSheet: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: WhipxColors.bottomNav,
            border: Border(
              top: BorderSide(color: WhipxColors.whiteWithOpacity(0.08)),
            ),
          ),
          child: PressableScale(
            enableHaptics: true,
            onTap: _confirmBooking,
            child: AnimatedScale(
              scale: _isConfirming ? 0.97 : 1,
              duration: const Duration(milliseconds: 120),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 56,
                decoration: BoxDecoration(
                  gradient: selectedTime != null
                      ? LinearGradient(
                          colors: [
                            WhipxColors.accent,
                            WhipxColors.accentWithOpacity(0.9),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  color: selectedTime == null ? WhipxColors.surfaceVariant : null,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: selectedTime != null
                      ? [
                          BoxShadow(
                            color: WhipxColors.accentWithOpacity(0.3),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: _isConfirming
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        'Confirm Booking',
                        style: TextStyle(
                          color: selectedTime != null
                              ? Colors.white
                              : WhipxColors.whiteWithOpacity(0.5),
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool dim = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: WhipxColors.whiteWithOpacity(0.5),
              fontSize: 13,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: dim ? WhipxColors.whiteWithOpacity(0.4) : Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _weekday(DateTime date) {
    const days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    return days[date.weekday % 7];
  }
}
