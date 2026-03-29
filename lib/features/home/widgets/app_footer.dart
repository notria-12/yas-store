import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 900;

    return Container(
      color: AppColors.darkNavy,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 48 : 24,
              vertical: 64,
            ),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: const _BrandColumn()),
                      const SizedBox(width: 32),
                      Expanded(
                          child: _LinkColumn(title: 'Suporte', links: const [
                        'Atendimento ao Cliente',
                        'Frete e Entrega',
                        'Trocas e Devoluções'
                      ])),
                      const SizedBox(width: 32),
                      Expanded(
                          child: _LinkColumn(title: 'Legal', links: const [
                        'Política de Privacidade',
                        'Termos de Serviço'
                      ])),
                      const SizedBox(width: 32),
                      Expanded(child: const _ContactColumn()),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _BrandColumn(),
                      const SizedBox(height: 40),
                      _LinkColumn(title: 'Suporte', links: const [
                        'Atendimento ao Cliente',
                        'Frete e Entrega',
                        'Trocas e Devoluções'
                      ]),
                      const SizedBox(height: 40),
                      const _ContactColumn(),
                    ],
                  ),
          ),
          const Divider(color: Color(0xFF1E2D3D), thickness: 1, height: 1),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 48 : 24,
              vertical: 28,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '© ${DateTime.now().year} ${AppConstants.storeName}. Todos os direitos reservados.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white.withOpacity(0.4),
                        fontSize: 12,
                      ),
                ),
                Row(
                  children: [
                    const _SocialIcon(Icons.facebook),
                    const SizedBox(width: 16),
                    const _SocialIcon(Icons.camera_alt_outlined),
                    const SizedBox(width: 16),
                    const _SocialIcon(Icons.chat_bubble_outline),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandColumn extends StatelessWidget {
  const _BrandColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppConstants.storeName,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontSize: 22,
              ),
        ),
        const SizedBox(height: 16),
        Text(
          'Curadoria das melhores peças de vestuário para o minimalista moderno. Cada peça conta uma história de artesanato.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white.withOpacity(0.5),
                fontSize: 13,
              ),
        ),
      ],
    );
  }
}

class _LinkColumn extends StatelessWidget {
  final String title;
  final List<String> links;

  const _LinkColumn({required this.title, required this.links});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: Colors.white,
                letterSpacing: 2,
                fontSize: 11,
              ),
        ),
        const SizedBox(height: 20),
        ...links.map(
          (link) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              link,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withOpacity(0.55),
                    fontSize: 13,
                  ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ContactColumn extends StatelessWidget {
  const _ContactColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CONTATO',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: Colors.white,
                letterSpacing: 2,
                fontSize: 11,
              ),
        ),
        const SizedBox(height: 20),
        Text(
          'Entre em contato pelo WhatsApp para pedidos, dúvidas ou informações sobre produtos.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white.withOpacity(0.55),
                fontSize: 13,
              ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Icon(Icons.chat, color: AppColors.whatsapp, size: 16),
            const SizedBox(width: 8),
            Text(
              '(99) 98101-5834',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whatsapp,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  const _SocialIcon(this.icon);

  @override
  Widget build(BuildContext context) {
    return Icon(icon, color: Colors.white.withOpacity(0.5), size: 18);
  }
}
