import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:video_player/video_player.dart';

import '../../../app/routes/app_routes.dart';
import '../controllers/auth_controller.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> with TickerProviderStateMixin {
  // Video Controller
  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;

  // Form State
  bool _obscurePassword = true;
  bool _rememberMe = false;

  // Color Palette
  static const Color forestGreen = Color(0xFF173B2B);
  static const Color darkBrown = Color(0xFF63463A);
  static const Color warmBeige = Color(0xFFF1E7D8);
  static const Color goldenAccent = Color(0xFFD3AE70);
  static const Color lightCream = Color(0xFFEDE5D6);
  static const Color textDark = Color(0xFF243D30);

  // Animations
  AnimationController? _pulseController;
  Animation<double>? _pulseAnimation;

  AnimationController? _entranceController;
  Animation<double>? _logoFade;
  Animation<double>? _logoScale;
  Animation<Offset>? _formSlide;
  Animation<double>? _formFade;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _initVideoPlayer();
  }

  void _initAnimations() {
    if (_entranceController == null) {
      // Pulse animation for logo
      _pulseController = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 3),
      )..repeat(reverse: true);

      _pulseAnimation = Tween<double>(begin: 0.98, end: 1.05).animate(
        CurvedAnimation(parent: _pulseController!, curve: Curves.easeInOut),
      );

      // Entrance sequence animations
      _entranceController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1200),
      );

      _logoFade = CurvedAnimation(
        parent: _entranceController!,
        curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
      );

      _logoScale = Tween<double>(begin: 0.8, end: 1.0).animate(
        CurvedAnimation(
          parent: _entranceController!,
          curve: const Interval(0.0, 0.5, curve: Curves.easeOutBack),
        ),
      );

      _formSlide = Tween<Offset>(
        begin: const Offset(0, 0.15),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _entranceController!,
          curve: const Interval(0.2, 0.8, curve: Curves.easeOutCubic),
        ),
      );

      _formFade = CurvedAnimation(
        parent: _entranceController!,
        curve: const Interval(0.2, 0.8, curve: Curves.easeOut),
      );

      _entranceController!.forward();
    }
  }

  Future<void> _initVideoPlayer() async {
    try {
      _videoController = VideoPlayerController.asset('assets/videos/restaurant_bg.mp4');
      await _videoController!.initialize();
      _videoController!.setLooping(true);
      _videoController!.setVolume(0.0);
      await _videoController!.play();

      if (mounted) {
        setState(() {
          _isVideoInitialized = true;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _isVideoInitialized = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _videoController?.pause();
    _videoController?.dispose();
    _pulseController?.dispose();
    _entranceController?.dispose();
    super.dispose();
  }

  Widget _buildCinematicTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: lightCream.withAlpha(240),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: goldenAccent.withAlpha(120), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(35),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        cursorColor: forestGreen,
        style: const TextStyle(
          color: textDark,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: darkBrown.withAlpha(180),
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(10),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: forestGreen.withAlpha(25),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: forestGreen, size: 20),
            ),
          ),
          suffixIcon: suffixIcon,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    _initAnimations();
    final controller = Get.find<AuthController>();

    final logoFadeAnim = _logoFade ?? const AlwaysStoppedAnimation(1.0);
    final logoScaleAnim = _logoScale ?? const AlwaysStoppedAnimation(1.0);
    final pulseAnim = _pulseAnimation ?? const AlwaysStoppedAnimation(1.0);
    final formSlideAnim = _formSlide ?? const AlwaysStoppedAnimation(Offset.zero);
    final formFadeAnim = _formFade ?? const AlwaysStoppedAnimation(1.0);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. Cinematic Background Video or Fallback Gradient
          Positioned.fill(
            child: _isVideoInitialized && _videoController != null && _videoController!.value.isInitialized
                ? SizedBox.expand(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: _videoController!.value.size.width,
                        height: _videoController!.value.size.height,
                        child: VideoPlayer(_videoController!),
                      ),
                    ),
                  )
                : Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF0D2218),
                          Color(0xFF38231B),
                          Color(0xFF173B2B),
                        ],
                      ),
                    ),
                  ),
          ),

          // 2. Luxury Multi-layer Gradient Overlay for Text Readability
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withAlpha(100),
                    forestGreen.withAlpha(150),
                    darkBrown.withAlpha(190),
                    forestGreen.withAlpha(230),
                  ],
                  stops: const [0.0, 0.35, 0.70, 1.0],
                ),
              ),
            ),
          ),

          // 3. Foreground Content with Entrance Sequence
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 16),

                  // Animated Logo & Tagline Header
                  FadeTransition(
                    opacity: logoFadeAnim,
                    child: ScaleTransition(
                      scale: logoScaleAnim,
                      child: Column(
                        children: [
                          ScaleTransition(
                            scale: pulseAnim,
                            child: Container(
                              height: 110,
                              width: 110,
                              decoration: BoxDecoration(
                                color: lightCream,
                                shape: BoxShape.circle,
                                border: Border.all(color: goldenAccent, width: 2.5),
                                boxShadow: [
                                  BoxShadow(
                                    color: goldenAccent.withAlpha(90),
                                    blurRadius: 20,
                                    spreadRadius: 2,
                                  ),
                                  BoxShadow(
                                    color: Colors.black.withAlpha(100),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/images/logo.png',
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => const Center(
                                    child: Icon(Icons.restaurant, color: forestGreen, size: 48),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'GOOD FOOD • GOOD MOOD',
                            style: TextStyle(
                              color: warmBeige,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 2.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 36),

                  // Animated Login Form Section
                  SlideTransition(
                    position: formSlideAnim,
                    child: FadeTransition(
                      opacity: formFadeAnim,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Welcome Back',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Sign in and enjoy something delicious.',
                            style: TextStyle(
                              fontSize: 14,
                              color: warmBeige,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Email Input Field
                          _buildCinematicTextField(
                            controller: controller.emailController,
                            hintText: 'Email Address',
                            icon: Icons.email_outlined,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 16),

                          // Password Input Field
                          _buildCinematicTextField(
                            controller: controller.passwordController,
                            hintText: 'Password',
                            icon: Icons.lock_outline_rounded,
                            obscureText: _obscurePassword,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                                color: forestGreen,
                                size: 20,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                          ),
                          const SizedBox(height: 10),

                          // Remember Me & Forgot Password Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  SizedBox(
                                    height: 24,
                                    width: 24,
                                    child: Checkbox(
                                      value: _rememberMe,
                                      activeColor: goldenAccent,
                                      checkColor: textDark,
                                      side: const BorderSide(color: warmBeige, width: 1.5),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      onChanged: (val) {
                                        setState(() {
                                          _rememberMe = val ?? false;
                                        });
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Remember me',
                                    style: TextStyle(color: warmBeige, fontSize: 13),
                                  ),
                                ],
                              ),
                              TextButton(
                                onPressed: () {},
                                child: const Text(
                                  'Forgot Password?',
                                  style: TextStyle(
                                    color: goldenAccent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 22),

                          // SIGN IN Button
                          Obx(
                            () => ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: forestGreen,
                                foregroundColor: Colors.white,
                                minimumSize: const Size.fromHeight(56),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(28),
                                ),
                                elevation: 8,
                                shadowColor: Colors.black.withAlpha(120),
                              ),
                              onPressed: controller.isLoading.value ? null : controller.login,
                              child: controller.isLoading.value
                                  ? Center(
                                      child: SizedBox(
                                        height: 38,
                                        width: 38,
                                        child: Lottie.asset(
                                          'assets/animations/tea.json',
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    )
                                  : Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        const Text(
                                          'SIGN IN',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 1.2,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Container(
                                          padding: const EdgeInsets.all(6),
                                          decoration: const BoxDecoration(
                                            color: goldenAccent,
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.arrow_forward_rounded,
                                            size: 16,
                                            color: textDark,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                          const SizedBox(height: 22),

                          // OR Divider
                          Row(
                            children: [
                              Expanded(child: Divider(color: warmBeige.withAlpha(100))),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: Text(
                                  'OR',
                                  style: TextStyle(color: warmBeige, fontSize: 12, fontWeight: FontWeight.bold),
                                ),
                              ),
                              Expanded(child: Divider(color: warmBeige.withAlpha(100))),
                            ],
                          ),
                          const SizedBox(height: 22),

                          // Continue with Google Button
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size.fromHeight(52),
                              side: BorderSide(color: goldenAccent.withAlpha(180)),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                              backgroundColor: lightCream,
                            ),
                            onPressed: () {
                              Get.snackbar('Google Login', 'Google Sign-In integration ready.');
                            },
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.g_mobiledata, size: 32, color: Colors.red),
                                SizedBox(width: 8),
                                Text(
                                  'Continue with Google',
                                  style: TextStyle(
                                    color: textDark,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 28),

                          // Register Prompt
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Don't have an account? ",
                                style: TextStyle(color: warmBeige),
                              ),
                              GestureDetector(
                                onTap: () => Get.toNamed(AppRoutes.REGISTER),
                                child: const Text(
                                  'Register Now',
                                  style: TextStyle(
                                    color: goldenAccent,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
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
}
