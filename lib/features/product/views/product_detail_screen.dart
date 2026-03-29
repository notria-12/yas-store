import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/di/service_locator.dart';
import '../../../core/theme/app_theme.dart';
import '../../cart/viewmodels/cart_view_model.dart';
import '../../home/widgets/app_footer.dart';
import '../../../data/models/product.dart';
import '../../home/widgets/product_card.dart';
import '../viewmodels/product_view_model.dart';

class ProductDetailScreen extends StatelessWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => sl<ProductViewModel>()..loadProduct(productId),
      child: const _ProductDetailContent(),
    );
  }
}

class _ProductDetailContent extends StatelessWidget {
  const _ProductDetailContent();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductViewModel>();
    final cartVm = context.read<CartViewModel>();
    final isDesktop = MediaQuery.of(context).size.width >= 1024;

    if (vm.product == null) {
      return Scaffold(
        appBar: _buildAppBar(context, cartVm),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(context, cartVm),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 32 : 16,
                vertical: isDesktop ? 32 : 16,
              ),
              child: isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 55,
                          child: _ProductGallery(vm: vm),
                        ),
                        const SizedBox(width: 64),
                        Expanded(
                          flex: 45,
                          child: _ProductDetails(vm: vm, cartVm: cartVm),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        _ProductGallery(vm: vm),
                        const SizedBox(height: 32),
                        _ProductDetails(vm: vm, cartVm: cartVm),
                      ],
                    ),
            ),
            if (vm.relatedProducts.isNotEmpty) ...[
              _RelatedProducts(products: vm.relatedProducts),
            ],
            const AppFooter(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, CartViewModel cartVm) {
    return AppBar(
      backgroundColor: Colors.white.withOpacity(0.92),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        onPressed: () => context.canPop() ? context.pop() : context.go('/'),
        icon: const Icon(Icons.arrow_back, color: AppColors.darkNavy),
      ),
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
        IconButton(
          onPressed: () => context.push('/carrinho'),
          icon: Badge(
            isLabelVisible: cartVm.itemCount > 0,
            label: Text(
              '${cartVm.itemCount}',
              style: const TextStyle(fontSize: 10, color: Colors.white),
            ),
            backgroundColor: AppColors.primary,
            child: const Icon(Icons.shopping_bag_outlined,
                color: AppColors.darkNavy, size: 24),
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}

class _ProductGallery extends StatelessWidget {
  final ProductViewModel vm;
  const _ProductGallery({required this.vm});

  @override
  Widget build(BuildContext context) {
    final product = vm.product!;
    final images =
        product.imageUrls.isNotEmpty ? product.imageUrls : [product.imageUrl];

    return Column(
      children: [
        AspectRatio(
          aspectRatio: 4 / 5,
          child: Container(
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(color: AppColors.surface),
            child: Image.network(
              images[vm.selectedImageIndex],
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFFEEEEEE),
              ),
            ),
          ),
        ),
        if (images.length > 1) ...[
          const SizedBox(height: 16),
          SizedBox(
            height: 80,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: images.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final isSelected = index == vm.selectedImageIndex;
                return GestureDetector(
                  onTap: () => vm.selectImage(index),
                  child: Container(
                    width: 80,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color:
                            isSelected ? AppColors.darkNavy : AppColors.border,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Image.network(
                      images[index],
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          Container(color: const Color(0xFFEEEEEE)),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}

class _ProductDetails extends StatelessWidget {
  final ProductViewModel vm;
  final CartViewModel cartVm;

  const _ProductDetails({required this.vm, required this.cartVm});

  @override
  Widget build(BuildContext context) {
    final product = vm.product!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Breadcrumb(),
        const SizedBox(height: 24),
        Text(
          product.name,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontSize: 32,
                height: 1.1,
              ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Text(
              'R\$ ${product.price.toStringAsFixed(2).replaceAll('.', ',')}',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
            ),
            // const SizedBox(width: 24),
            // _StarRating(rating: product.rating, count: product.reviewCount),
          ],
        ),
        const SizedBox(height: 32),
        Text(
          product.description,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
                height: 1.7,
                fontSize: 15,
              ),
        ),
        const SizedBox(height: 32),
        const Divider(),
        const SizedBox(height: 32),
        if (product.colors.isNotEmpty) ...[
          _ColorSelector(vm: vm),
          const SizedBox(height: 32),
        ],
        _SizeSelector(vm: vm),
        const SizedBox(height: 40),
        _ActionButtons(vm: vm, cartVm: cartVm),
        // const SizedBox(height: 32),
        // _EditorialAccents(),
        // const SizedBox(height: 32),
      ],
    );
  }
}

class _Breadcrumb extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => context.go('/'),
          child: Text(
            'Início',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                  decoration: TextDecoration.underline,
                ),
          ),
        ),
        const SizedBox(width: 8),
        const Icon(Icons.chevron_right,
            size: 12, color: AppColors.textSecondary),
        const SizedBox(width: 8),
        Text(
          'Camisetas',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
      ],
    );
  }
}

class _StarRating extends StatelessWidget {
  final double rating;
  final int count;
  const _StarRating({required this.rating, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List.generate(5, (i) {
          return Icon(
            i < rating.floor() ? Icons.star : Icons.star_border,
            size: 14,
            color: const Color(0xFFFBBF24),
          );
        }),
        const SizedBox(width: 8),
        Text(
          '$count avaliações',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _ColorSelector extends StatelessWidget {
  final ProductViewModel vm;
  const _ColorSelector({required this.vm});

  @override
  Widget build(BuildContext context) {
    final product = vm.product!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'COR / ${vm.selectedColor.toUpperCase()}',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppColors.textPrimary,
                letterSpacing: 1.5,
                fontSize: 11,
              ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          children: product.colors.map((color) {
            final isSelected = vm.selectedColor == color.name;
            return GestureDetector(
              onTap: () => vm.selectColor(color.name),
              child: Tooltip(
                message: color.name,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Color(color.colorValue),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color:
                          isSelected ? AppColors.darkNavy : Colors.transparent,
                      width: 2,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.darkNavy.withOpacity(0.2),
                              blurRadius: 4,
                              spreadRadius: 1,
                            )
                          ]
                        : null,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _SizeSelector extends StatelessWidget {
  final ProductViewModel vm;
  const _SizeSelector({required this.vm});

  @override
  Widget build(BuildContext context) {
    final product = vm.product!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'TAMANHO / ${vm.selectedSize}',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppColors.textPrimary,
                    letterSpacing: 1.5,
                    fontSize: 11,
                  ),
            ),
            // TextButton(
            //   onPressed: () {},
            //   style: TextButton.styleFrom(
            //     padding: EdgeInsets.zero,
            //     minimumSize: Size.zero,
            //   ),
            //   child: Text(
            //     'Guia de tamanhos',
            //     style: Theme.of(context).textTheme.bodySmall?.copyWith(
            //           decoration: TextDecoration.underline,
            //           color: AppColors.textSecondary,
            //         ),
            //   ),
            // ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: product.sizes.map((size) {
            final isSelected = vm.selectedSize == size;
            return GestureDetector(
              onTap: () => vm.selectSize(size),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.darkNavy : Colors.transparent,
                  border: Border.all(
                    color: isSelected ? AppColors.darkNavy : AppColors.border,
                  ),
                ),
                child: Text(
                  size,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color:
                            isSelected ? Colors.white : AppColors.textPrimary,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                        fontSize: 13,
                      ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _ActionButtons extends StatelessWidget {
  final ProductViewModel vm;
  final CartViewModel cartVm;

  const _ActionButtons({required this.vm, required this.cartVm});

  void _showAddedSnackbar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Produto adicionado ao carrinho!'),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'VER CARRINHO',
          textColor: Colors.white,
          onPressed: () => context.push('/carrinho'),
        ),
      ),
    );
  }

  Future<void> _openWhatsApp(BuildContext context) async {
    final product = vm.product!;
    final message = AppConstants.buildProductMessage(
      product.name,
      vm.selectedSize,
      vm.selectedColor,
      product.price,
    );
    final url = AppConstants.whatsappUrl(message);
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = vm.product!;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              cartVm.addItem(product, vm.selectedSize, vm.selectedColor);
              _showAddedSnackbar(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.darkNavy,
              foregroundColor: Colors.white,
              shape:
                  const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
              textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    letterSpacing: 1.4,
                    fontSize: 13,
                  ),
            ),
            child: const Text('ADICIONAR AO CARRINHO'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton.icon(
            onPressed: () => _openWhatsApp(context),
            icon: const Icon(Icons.chat, size: 20),
            label: const Text('COMPRAR VIA WHATSAPP'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.whatsapp,
              foregroundColor: Colors.white,
              shape:
                  const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
              textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    letterSpacing: 1.4,
                    fontSize: 13,
                  ),
            ),
          ),
        ),
      ],
    );
  }
}

class _EditorialAccents extends StatelessWidget {
  const _EditorialAccents();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        _Accent(
          icon: Icons.local_shipping_outlined,
          title: 'Frete Grátis',
          subtitle: 'Em compras acima de R\$ 200',
        ),
        SizedBox(width: 32),
        _Accent(
          icon: Icons.autorenew,
          title: 'Troca Fácil',
          subtitle: 'Até 30 dias após a compra',
        ),
      ],
    );
  }
}

class _Accent extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _Accent({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppColors.textSecondary),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
            ),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}

class _RelatedProducts extends StatelessWidget {
  final List<Product> products;
  const _RelatedProducts({required this.products});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 1024;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 32 : 16,
        vertical: 32,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(),
          const SizedBox(height: 40),
          Text(
            'Você também pode gostar',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 32),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isDesktop ? 3 : 2,
              crossAxisSpacing: isDesktop ? 48 : 16,
              mainAxisSpacing: 32,
              childAspectRatio: 0.65,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) =>
                ProductCard(product: products[index]),
          ),
          const SizedBox(height: 64),
        ],
      ),
    );
  }
}
