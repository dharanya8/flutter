import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../screens/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> fadeAnimation;
  late Animation<double> scaleAnimation;
  late Animation<double> slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200));

    fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    scaleAnimation = Tween<double>(
      begin: 0.7,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    slideAnimation = Tween<double>(
      begin: 60,
      end: 0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutExpo));

    _controller.forward();

    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget floatingCircle({
    required double size,
    required double top,
    required double left,
    required double opacity,
  }) {
    return Positioned(
      top: top,
      left: left,
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(opacity)),
      ),
    );
  }

  Widget floatingIcon({required IconData icon, required double top, required double left}) {
    return Positioned(
      top: top,
      left: left,
      child: Opacity(opacity: 0.08, child: Icon(icon, color: Colors.white, size: 70)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF7F00FF), Color(0xFF9D00FF), Color(0xFFE100FF)],
          ),
        ),

        child: Stack(
          children: [
            // 🔥 BACKGROUND CIRCLES
            floatingCircle(size: 260, top: -80, left: -50, opacity: 0.10),

            floatingCircle(size: 220, top: 120, left: 280, opacity: 0.08),

            floatingCircle(size: 180, top: 620, left: -40, opacity: 0.08),

            floatingCircle(size: 140, top: 520, left: 280, opacity: 0.06),

            // 🔥 SPORTS ICONS
            floatingIcon(icon: Icons.sports_cricket, top: 100, left: 30),

            floatingIcon(icon: Icons.sports_tennis, top: 220, left: 300),

            floatingIcon(icon: Icons.sports_basketball, top: 520, left: 40),

            floatingIcon(icon: Icons.sports_esports, top: 680, left: 260),

            // 🔥 MAIN CONTENT
            Center(
              child: FadeTransition(
                opacity: fadeAnimation,

                child: AnimatedBuilder(
                  animation: slideAnimation,

                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, slideAnimation.value),

                      child: ScaleTransition(
                        scale: scaleAnimation,

                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // 🔥 LOGO
                            Container(
                              height: 170,
                              width: 170,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(45),

                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [Colors.white, Color(0xFFF5F3FF)],
                                ),

                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.18),
                                    blurRadius: 35,
                                    offset: const Offset(0, 14),
                                  ),
                                ],
                              ),

                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    height: 120,
                                    width: 120,

                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: const Color(0xFF7F00FF).withOpacity(0.08),
                                    ),
                                  ),

                                  const Icon(
                                    Icons.emoji_events_rounded,
                                    color: Color(0xFF7F00FF),
                                    size: 90,
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 40),

                            // 🔥 TITLE
                            Text(
                              "ToTo Sports",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 42,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),

                            const SizedBox(height: 14),

                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),

                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(30),

                                border: Border.all(color: Colors.white.withOpacity(0.15)),
                              ),

                              child: Text(
                                "PLAY • COMPETE • WIN",
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 3,
                                ),
                              ),
                            ),

                            const SizedBox(height: 80),

                            // 🔥 LOADER
                            Container(
                              padding: const EdgeInsets.all(14),

                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.12),
                                shape: BoxShape.circle,
                              ),

                              child: SizedBox(
                                height: 34,
                                width: 34,

                                child: CircularProgressIndicator(
                                  strokeWidth: 3.2,
                                  color: Colors.white,
                                  backgroundColor: Colors.white.withOpacity(0.15),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // 🔥 BOTTOM TEXT
            Positioned(
              bottom: 35,
              left: 0,
              right: 0,

              child: Center(
                child: Text(
                  "Powered by ToTo Sports",
                  style: GoogleFonts.poppins(
                    color: Colors.white.withOpacity(0.75),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
