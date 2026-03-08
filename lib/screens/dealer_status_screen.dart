import 'package:flutter/material.dart';

class DealerStatusScreen extends StatelessWidget {
  final String status; // pending | approved | rejected

  const DealerStatusScreen({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                status == 'approved'
                    ? Icons.check_circle
                    : status == 'rejected'
                    ? Icons.cancel
                    : Icons.hourglass_top,
                size: 80,
                color: status == 'approved'
                    ? Colors.green
                    : status == 'rejected'
                    ? Colors.redAccent
                    : const Color(0xFF663399),
              ),
              const SizedBox(height: 24),
              Text(
                _title(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                _description(),
                style: const TextStyle(color: Colors.grey, fontSize: 14),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              if (status != 'pending')
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF663399),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Go Back',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _title() {
    switch (status) {
      case 'approved':
        return 'You’re Approved 🎉';
      case 'rejected':
        return 'Application Rejected';
      default:
        return 'Approval Pending';
    }
  }

  String _description() {
    switch (status) {
      case 'approved':
        return 'Your studio has been approved. You can now start accepting bookings on Whipx.';
      case 'rejected':
        return 'Unfortunately, your application did not meet our requirements. Please contact support for details.';
      default:
        return 'Your studio application is under review. This usually takes 24–48 hours.';
    }
  }
}
