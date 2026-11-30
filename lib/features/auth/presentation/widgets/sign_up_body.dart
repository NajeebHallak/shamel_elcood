import 'package:al_attrash/features/auth/presentation/widgets/dark_blur_overlay.dart';
import 'package:al_attrash/features/auth/presentation/widgets/sign_up_bloc_consumer.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SignUpBody extends StatelessWidget {
  const SignUpBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      body: Stack(
        children: [
          // 🌟 1. Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/mages.png', // نفس صورة الدخول لتوحيد التجربة
              fit: BoxFit.cover,
            ),
          ),

          // 🌟 2. Lottie Animated Particles (Stateless!)
          Positioned.fill(
            child: Opacity(
              opacity: 0.6,
              child: Lottie.network(
                'https://lottie.host/80cba007-8e6c-48b4-be71-cfd16f8490a6/4qXj8n054M.json',
                fit: BoxFit.cover,
                repeat: true,
                animate: true,
                errorBuilder: (context, error, stackTrace) => const SizedBox(),
              ),
            ),
          ),

          // 🌟 3. Dark Overlay / Blur effect for readability
          const Positioned.fill(child: DarkBlurOverlay()),

          // 🌟 4. The Sign Up Body (Glassmorphism Container)
          SafeArea(child: Center(child: SignUpBlocConsumer())),
        ],
      ),
    );
  }
}
