import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'solar_system_screen.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _idleController;
  late AnimationController _launchController;
  late Animation<double> _flyAnimation;
  late AnimationController _shakeController;

  bool _isLaunching = false;

  @override
  void initState() {
    super.initState();

    // 1. Animasi Mengambang (Idle)
    _idleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    // 2. Animasi Peluncuran (Launch)
    _launchController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _flyAnimation = Tween<double>(begin: 0, end: -1200).animate(
      CurvedAnimation(parent: _launchController, curve: Curves.easeInExpo),
    );

    // 3. Animasi Getaran Mesin
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 50),
    );
  }

  @override
  void dispose() {
    _idleController.dispose();
    _launchController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  // --- LOGIKA PELUNCURAN ROKET ---
  void _startLaunchSequence() async {
    if (_isLaunching) return;

    setState(() {
      _isLaunching = true;
    });

    // Tahap 1: Getar (Ignition)
    _shakeController.repeat(reverse: true);
    await Future.delayed(const Duration(milliseconds: 800));
    _shakeController.stop();

    // Tahap 2: Terbang (Liftoff)
    await _launchController.forward();

    // Tahap 3: Pindah Halaman
    if (mounted) {
      Navigator.push(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 800),
          pageBuilder: (_, __, ___) => const SolarSystemScreen(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ).then((_) {
        // Reset saat kembali
        _launchController.reset();
        setState(() {
          _isLaunching = false;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Background Luar Angkasa
          const SpaceBackground(),

          SafeArea(
            // FIX: Menggunakan SingleChildScrollView agar tidak error Overflow (Garis Kuning)
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                children: [
                  // 2. HEADER: Judul Aplikasi
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24.0, 30.0, 24.0, 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Selamat Datang,",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                                letterSpacing: 1.0,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "SPACE EXPLORER",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        // Ikon Profil / Avatar
                        Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.blueAccent,
                              width: 2,
                            ),
                          ),
                          child: const CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.white24,
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Jarak (Pengganti Spacer)
                  const SizedBox(height: 50),

                  // 3. ROKET (ANIMASI UTAMA)
                  GestureDetector(
                    onTap: _startLaunchSequence,
                    child: AnimatedBuilder(
                      animation: Listenable.merge([
                        _idleController,
                        _launchController,
                        _shakeController,
                      ]),
                      builder: (context, child) {
                        double idleY =
                            10 * math.sin(_idleController.value * 2 * math.pi);
                        double launchY = _flyAnimation.value;
                        double shakeX =
                            _isLaunching && _launchController.value < 0.2
                            ? math.sin(_shakeController.value * 20) * 4
                            : 0;

                        return Transform.translate(
                          offset: Offset(shakeX, idleY + launchY),
                          child: Column(
                            children: [
                              // Lingkaran Cahaya di belakang roket
                              Container(
                                width: 180,
                                height: 180,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      Colors.blueAccent.withOpacity(0.4),
                                      Colors.transparent,
                                    ],
                                    stops: const [0.3, 1.0],
                                  ),
                                ),
                                child: const Icon(
                                  Icons.rocket_launch_rounded,
                                  size: 120,
                                  color: Colors.white,
                                ),
                              ),

                              // EFEK API SAAT MELUNCUR
                              if (_isLaunching)
                                TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0.0, end: 1.0),
                                  duration: const Duration(milliseconds: 500),
                                  builder: (context, value, child) {
                                    return Container(
                                      width: 40 + (value * 30),
                                      height: 80 + (value * 120),
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.orange,
                                            Colors.red,
                                            Colors.transparent,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(50),
                                      ),
                                    );
                                  },
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  // Jarak (Pengganti Spacer)
                  const SizedBox(height: 60),

                  // 4. MENU NAVIGASI (DASHBOARD)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1), // Efek kaca
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.white12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Pusat Kontrol Misi",
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            // TOMBOL 1: JELAJAH
                            Expanded(
                              child: _buildMenuButton(
                                title: "Mulai Jelajah",
                                icon: Icons.public,
                                color: Colors.blueAccent,
                                onTap: _startLaunchSequence,
                              ),
                            ),
                            const SizedBox(width: 15),
                            // TOMBOL 2: KUIS
                            Expanded(
                              child: _buildMenuButton(
                                title: "Kuis Antariksa",
                                icon: Icons.psychology,
                                color: Colors.purpleAccent,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const QuizScreen(),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget Pembantu untuk Tombol Menu
  Widget _buildMenuButton({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.5)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.8),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- BACKGROUND ANIMASI BINTANG ---
class SpaceBackground extends StatelessWidget {
  const SpaceBackground({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
        ),
      ),
      child: Stack(
        children: List.generate(40, (index) {
          final random = math.Random();
          return Positioned(
            left: random.nextDouble() * MediaQuery.of(context).size.width,
            top: random.nextDouble() * MediaQuery.of(context).size.height,
            child: Container(
              width: random.nextDouble() * 2 + 1,
              height: random.nextDouble() * 2 + 1,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(
                  random.nextDouble() * 0.6 + 0.2,
                ),
                shape: BoxShape.circle,
              ),
            ),
          );
        }),
      ),
    );
  }
}
