import 'dart:async';

import 'package:flutter/material.dart';
import '../widgets/workora_logo.dart';

/// Branded launch splash screen for Workora that transitions smoothly
/// to [child] once the brief intro completes.
class WorkoraSplashScreen extends StatefulWidget {
  const WorkoraSplashScreen({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 900),
  });

  final Widget child;
  final Duration duration;

  @override
  State<WorkoraSplashScreen> createState() => _WorkoraSplashScreenState();
}

class _WorkoraSplashScreenState extends State<WorkoraSplashScreen> {
  bool _showHome = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.duration, () {
      if (!mounted) return;
      setState(() => _showHome = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_showHome) return widget.child;

    final theme = Theme.of(context);
    return Scaffold(
      key: const Key('workora_splash_screen'),
      backgroundColor: const Color(0xFF1565C0),
      body: SafeArea(
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0.85, end: 1.0),
            duration: const Duration(milliseconds: 420),
            curve: Curves.easeOutBack,
            builder: (context, scale, child) {
              return Transform.scale(scale: scale, child: child);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const WorkoraLogo(size: 96),
                const SizedBox(height: 20),
                Text(
                  'Workora',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Know your workplace rights, offline.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.88),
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
