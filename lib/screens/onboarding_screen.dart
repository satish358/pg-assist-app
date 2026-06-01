import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final height = mediaQuery.size.height;
    
    return Scaffold(
      body: Stack(
        children: [
          // Ambient Background Gradients
          Positioned(
            top: -height * 0.15,
            left: -mediaQuery.size.width * 0.1,
            child: Container(
              width: mediaQuery.size.width * 0.8,
              height: mediaQuery.size.width * 0.8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryContainer.withOpacity(0.15),
              ),
            ),
          ),
          Positioned(
            bottom: -height * 0.1,
            right: -mediaQuery.size.width * 0.1,
            child: Container(
              width: mediaQuery.size.width * 0.7,
              height: mediaQuery.size.width * 0.7,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.secondaryContainer.withOpacity(0.2),
              ),
            ),
          ),

          // Main Layout
          SafeArea(
            top: false,
            bottom: true,
            child: SingleChildScrollView(
              child: Container(
                constraints: BoxConstraints(minHeight: height),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Top Hero Area
                    Container(
                      width: double.infinity,
                      height: height * 0.45,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(64.0),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x0C280357),
                            blurRadius: 30,
                            offset: Offset(0, 10),
                          )
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(64.0),
                        ),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.network(
                              'https://lh3.googleusercontent.com/aida-public/AB6AXuBQAuzhmlPKL2v3K3cVp5Oyx2YWstOyVL5v8_AO2Y6rQcMOzOlkY3PYbmO7_znhVPemMwRSKinLGdh_nhLFbV6-GcSoiUgRAuqpRjuzlEiAHWFhYkLCTtagkdQLMvMRawmZIDljy1_Y1FISoJZEmwm4kgkGie70EH75O9AibgWDXL9XJsTfDp7xA15MKWNu2j-FJN_JFd3ElrOWgvmqj9UfzTxbsPWucZjurdV6lHMxVcCuAoc3A0Lee2cM71lRG3Fygzy-mA2EAumv',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                color: AppColors.primaryContainer,
                                child: const Icon(
                                  Icons.home_work_outlined,
                                  color: Colors.white,
                                  size: 80,
                                ),
                              ),
                            ),
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 0,
                              height: 120,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      AppColors.background,
                                      AppColors.background.withOpacity(0.7),
                                      Colors.transparent,
                                    ],
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Content & Actions Area
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'STAY FIND',
                            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              color: AppColors.primary,
                              letterSpacing: 4.0,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'find your perfect stay',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.onSurfaceVariant,
                              fontWeight: FontWeight.w300,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          
                          const SizedBox(height: 24),

                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoginScreen(startOnSignup: true),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              minimumSize: const Size.fromHeight(56),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                            ),
                            child: const Text('GET STARTED'),
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoginScreen(startOnSignup: false),
                                ),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size.fromHeight(56),
                              side: const BorderSide(color: Colors.transparent),
                              foregroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                            ).copyWith(
                              overlayColor: WidgetStateProperty.all(
                                AppColors.primary.withOpacity(0.08),
                              ),
                            ),
                            child: const Text('LOGIN'),
                          ),

                          const SizedBox(height: 20),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 24,
                                height: 4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(2),
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                width: 4,
                                height: 4,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.outlineVariant,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                width: 4,
                                height: 4,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.outlineVariant,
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
          ),
        ],
      ),
    );
  }
}
