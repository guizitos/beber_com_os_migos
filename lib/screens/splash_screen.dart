import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/radial_background.dart';
import '../theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))
    ..forward();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<AppPalette>() ?? AppPalette.light;
    return Scaffold(
      body: Stack(
        children: [
          const RadialAnimatedBackground(),
          Center(
            child: ScaleTransition(
              scale: CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.local_bar, size: 96, color: palette.accent),
                  const SizedBox(height: 16),
                  Text('Bebedeira com Amigos',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: palette.onSurfaceText,
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('Jogue com responsabilidade',
                    style: GoogleFonts.poppins(color: palette.onSurfaceText.withOpacity(0.85)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
