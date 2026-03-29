import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/di/service_locator.dart';
import '../../../core/theme/app_theme.dart';
import '../../cart/viewmodels/cart_view_model.dart';
import '../viewmodels/home_view_model.dart';
import '../widgets/app_footer.dart';
import '../widgets/hero_banner.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => sl<HomeViewModel>(),
      child: const _HomeContent(),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 1024;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 32 : 0,
                vertical: isDesktop ? 32 : 0,
              ),
              child: const HeroBanner(),
            ),
            _ProductSection(),
            const AppFooter(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white.withOpacity(0.92),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      title: GestureDetector(
        onTap: () => context.go('/'),
        child: Text(
          AppConstants.storeName,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 22,
                color: AppColors.darkNavy,
              ),
        ),
      ),
      centerTitle: false,
      actions: [
        _CartIconButton(),
        const SizedBox(width: 8),
      ],
    );
  }
}

class _CartIconButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<CartViewModel>(
      builder: (context, cart, _) {
        return IconButton(
          onPressed: () => context.push('/carrinho'),
          icon: Badge(
            isLabelVisible: cart.itemCount > 0,
            label: Text(
              '${cart.itemCount}',
              style: const TextStyle(fontSize: 10, color: Colors.white),
            ),
            backgroundColor: AppColors.primary,
            child: const Icon(Icons.shopping_bag_outlined,
                color: AppColors.darkNavy, size: 24),
          ),
        );
      },
    );
  }
}

class _ProductSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();
    final products = vm.products;
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 1024;
    final isTablet = width >= 600 && width < 1024;
    final crossAxisCount = isDesktop ? 3 : (isTablet ? 2 : 1);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 32 : 16,
        vertical: 0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 48),
          _SectionToolbar(count: products.length),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: isDesktop ? 48 : 16,
              mainAxisSpacing: isDesktop ? 64 : 32,
              childAspectRatio: isDesktop ? 0.62 : (isTablet ? 0.55 : 0.62),
            ),
            itemCount: products.length,
            itemBuilder: (context, index) =>
                ProductCard(product: products[index]),
          ),
          const SizedBox(height: 96),
          _LoadMoreButton(),
          const SizedBox(height: 96),
        ],
      ),
    );
  }
}

class _SectionToolbar extends StatelessWidget {
  final int count;
  const _SectionToolbar({required this.count});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      'COLEÇÕES / CAMISETAS',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: AppColors.textMuted,
                            letterSpacing: 2.4,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    '$count PEÇAS',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.textSecondary,
                          letterSpacing: 1.0,
                          fontSize: 10,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Divider(),
      ],
    );
  }
}

class _LoadMoreButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            'EXPLORAR MAIS PEÇAS',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.textPrimary.withOpacity(0.4),
                  letterSpacing: 4,
                  fontSize: 10,
                ),
          ),
          const SizedBox(height: 16),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.keyboard_arrow_down,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
