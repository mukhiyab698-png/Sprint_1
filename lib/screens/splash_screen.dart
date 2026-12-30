import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1700), _continue);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _continue() {
    if (!mounted) return;
    _timer?.cancel();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const OnboardingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: MithilaColors.paper,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: MithilaColors.paper,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: SafeArea(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _continue,
            child: Column(
              children: [
                const Spacer(flex: 4),
                const BrandMark(size: 132),
                const SizedBox(height: 28),
                const Text(
                  'A little tradition. Every day.',
                  style: TextStyle(color: MithilaColors.muted, fontSize: 13),
                ),
                const Spacer(flex: 2),
                const Text(
                  'FROM MITHILA, NEPAL',
                  style: TextStyle(
                    color: MithilaColors.green,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
                const Spacer(flex: 3),
                Container(
                  width: 52,
                  height: 3,
                  decoration: BoxDecoration(
                    color: MithilaColors.green.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: 27,
                    decoration: BoxDecoration(
                      color: MithilaColors.green,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
