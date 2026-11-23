import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../shared/widgets/brand_mark.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: dark
                ? [AppColors.navy, const Color(0xFF111D42), AppColors.navy]
                : [
                    const Color(0xFFEAF2FF),
                    Colors.white,
                    const Color(0xFFF3EEFF),
                  ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 22),
                const Row(
                  children: [
                    BrandMark(size: 48),
                    SizedBox(width: 12),
                    Text(
                      'MtaaConnect',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -.7,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Center(
                  child: Container(
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          AppColors.blue.withValues(alpha: .25),
                          AppColors.violet.withValues(alpha: .08),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: const Center(child: BrandMark(size: 116)),
                  ),
                ),
                const SizedBox(height: 38),
                Text(
                  'Your neighbourhood.\nOne connection away.',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                    height: 1.08,
                    letterSpacing: -1.3,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Discover trusted local services, connect with skilled professionals and help great businesses grow.',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    height: 1.55,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .68),
                  ),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    onPressed: () => context.go('/home'),
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      backgroundColor: AppColors.blue,
                    ),
                    child: const Text(
                      'Explore MtaaConnect',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Center(
                  child: Text(
                    'DISCOVER  •  CONNECT  •  GROW',
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 2.2,
                      fontWeight: FontWeight.w800,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: .48),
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
