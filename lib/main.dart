import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:whipx/admin/admin_app.dart';
import 'package:whipx/screens/login_screen.dart';
import 'package:whipx/screens/onboarding_screen.dart';
import 'package:whipx/services/onboarding_storage.dart';
import 'package:whipx/theme/whipx_theme.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final isAdminWeb = kIsWeb && Uri.base.path.startsWith('/admin');
  if (isAdminWeb) {
    runApp(const AdminApp());
  } else {
    runApp(const WhipxApp());
  }
}

class WhipxApp extends StatelessWidget {
  const WhipxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: WhipxTheme.dark,
      home: const _InitialRoute(),
    );
  }
}

class _InitialRoute extends StatefulWidget {
  const _InitialRoute();

  @override
  State<_InitialRoute> createState() => _InitialRouteState();
}

class _InitialRouteState extends State<_InitialRoute> {
  bool? _seenOnboarding;

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final seen = await OnboardingStorage.hasSeenOnboarding();
    if (mounted) setState(() => _seenOnboarding = seen);
  }

  @override
  Widget build(BuildContext context) {
    if (_seenOnboarding == null) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: WhipxColors.accent,
            ),
          ),
        ),
      );
    }
    return _seenOnboarding == true ? const LoginScreen() : const OnboardingScreen();
  }
}
