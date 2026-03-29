import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class HeroBanner extends StatelessWidget {
  const HeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 1024;
    final isMobile = MediaQuery.of(context).size.width < 600;
    final height = isDesktop ? 614.0 : (isMobile ? 320.0 : 460.0);

    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.darkNavy,
        borderRadius: BorderRadius.circular(isDesktop ? 8 : 0),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1556905055-8f358a7a47b2?w=1400&q=80',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(color: AppColors.darkNavy),
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Color(0x9905111E),
                  Color(0x0005111E),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 64 : 24,
              vertical: isDesktop ? 80 : 32,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  color: AppColors.primary,
                  child: Text(
                    'NOVA COLEÇÃO',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.5,
                        ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Simplicidade\nEstrutural.',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontSize: isDesktop ? 72 : (isMobile ? 36 : 52),
                        color: Colors.white,
                        height: 1.0,
                        letterSpacing: isDesktop ? -3.6 : -1.8,
                      ),
                ),
                const SizedBox(height: 24),
                if (!isMobile)
                  SizedBox(
                    width: isDesktop ? 420 : 320,
                    child: Text(
                      'A nova coleção core foca em algodão orgânico de alta gramatura e silhuetas arquitetônicas. Criada para o minimalista moderno.',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: isDesktop ? 16 : 14,
                          ),
                    ),
                  ),
                if (isMobile)
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      'Algodão orgânico de alta gramatura e silhuetas arquitetônicas.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white.withOpacity(0.9),
                          ),
                    ),
                  ),
                const SizedBox(height: 32),
                GestureDetector(
                  onTap: () => context.go('/'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 16),
                    color: AppColors.primary,
                    child: Text(
                      'EXPLORAR COLEÇÃO',
                      style:
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: Colors.white,
                                letterSpacing: 1.4,
                              ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
