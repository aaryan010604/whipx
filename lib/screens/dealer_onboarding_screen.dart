import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class DealerOnboardingScreen extends StatefulWidget {
  const DealerOnboardingScreen({super.key});

  @override
  State<DealerOnboardingScreen> createState() => _DealerOnboardingScreenState();
}

class _DealerOnboardingScreenState extends State<DealerOnboardingScreen> {
  final _studioNameCtrl = TextEditingController();
  final _ownerNameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();

  final Set<String> _selectedServices = <String>{};
  bool _submitting = false;

  @override
  void dispose() {
    _studioNameCtrl.dispose();
    _ownerNameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _addressCtrl.dispose();
    _cityCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFF111111),
        elevation: 0,
        title: const Text(
          'Register Your Studio',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const SizedBox(height: 8),

            // Intro
            const Text(
              'Partner with Whipx',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Submit your studio details. Our team will review and approve your profile before going live.',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),

            const SizedBox(height: 24),

            _InputField(label: 'Studio Name', controller: _studioNameCtrl),
            _InputField(label: 'Owner Name', controller: _ownerNameCtrl),
            _InputField(
              label: 'Phone Number',
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
            ),
            _InputField(
              label: 'Email Address',
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
            ),
            _InputField(
              label: 'Studio Address',
              controller: _addressCtrl,
              maxLines: 2,
            ),
            _InputField(label: 'City', controller: _cityCtrl),

            const SizedBox(height: 16),

            // Services
            const Text(
              'Services Offered',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final label in const [
                  'Car Wash',
                  'Ceramic Coating',
                  'PPF',
                  'Interior Cleaning',
                  'Detailing',
                ])
                  _ServiceChip(
                    label: label,
                    selected: _selectedServices.contains(label),
                    onTap: () {
                      setState(() {
                        if (_selectedServices.contains(label)) {
                          _selectedServices.remove(label);
                        } else {
                          _selectedServices.add(label);
                        }
                      });
                    },
                  ),
              ],
            ),

            const SizedBox(height: 32),

            // Submit Button
            SizedBox(
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF663399),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                ),
                onPressed: _submitting ? null : () => _submit(context),
                child: _submitting
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.4,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Submit for Approval',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 16),

            // Info
            const Text(
              'Approval usually takes 24–48 hours.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit(BuildContext context) async {
    final name = _studioNameCtrl.text.trim();
    final owner = _ownerNameCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final address = _addressCtrl.text.trim();
    final city = _cityCtrl.text.trim();

    if (name.isEmpty || owner.isEmpty || phone.isEmpty || city.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in studio name, owner, phone, and city.'),
        ),
      );
      return;
    }

    setState(() => _submitting = true);

    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;

      await FirebaseFirestore.instance.collection('studios').add({
        'name': name,
        'ownerName': owner,
        'phone': phone,
        'email': email,
        'address': address,
        'city': city,
        'services': _selectedServices.toList(),
        'status': 'pending',
        'verified': false,
        'createdBy': uid,
        'createdAt': FieldValue.serverTimestamp(),
      });

      setState(() => _submitting = false);
      _showSubmittedDialog(context);
    } catch (e) {
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to submit studio. Please try again.'),
        ),
      );
    }
  }

  void _showSubmittedDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF111111),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Submitted 🎉',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'Your studio details have been submitted successfully. Our team will review and get back to you soon.',
          style: TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Okay',
              style: TextStyle(color: Color(0xFF663399)),
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------
// INPUT FIELD
// --------------------
class _InputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final int maxLines;

  const _InputField({
    required this.label,
    required this.controller,
    this.keyboardType,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFF111111),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------
// SERVICE CHIP
// --------------------
class _ServiceChip extends StatelessWidget {
  final String label;

  final bool selected;
  final VoidCallback onTap;

  const _ServiceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF663399) : const Color(0xFF111111),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? const Color(0xFFBB86FF) : const Color(0xFF663399),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ),
    );
  }
}
