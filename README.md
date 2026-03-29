# YAS Store

Catálogo de e-commerce Flutter responsivo (web + mobile) com redirecionamento para WhatsApp para finalização de compras.

## Sobre o projeto

A YAS Store é um catálogo digital de moda que permite aos clientes explorar produtos e enviar pedidos diretamente via WhatsApp. Não há checkout integrado — toda compra é finalizada por mensagem.

## Tecnologias

- **Flutter** (Web + Mobile)
- **GoRouter** — Navegação declarativa
- **GetIt** — Injeção de dependência
- **Provider / ChangeNotifier** — Gerência de estado
- **Google Fonts** — Manrope + Inter
- **url_launcher** — Redirecionamento para WhatsApp

## Arquitetura

O projeto segue o padrão **MVVM** com a seguinte estrutura:

```
lib/
├── core/
│   ├── constants/     # AppConstants (WhatsApp URL, nome da loja)
│   ├── di/            # ServiceLocator (GetIt)
│   ├── router/        # AppRouter (GoRouter)
│   └── theme/         # AppTheme, AppColors
├── data/
│   ├── models/        # Product, CartItem
│   └── repositories/  # ProductRepository (dados estáticos)
├── features/
│   ├── cart/          # CartViewModel + CartScreen
│   ├── home/          # HomeViewModel + HomeScreen + widgets
│   └── product/       # ProductViewModel + ProductDetailScreen
└── main.dart
```

## Telas

| Rota | Tela |
|---|---|
| `/` | Home — Hero banner + grid de produtos |
| `/produto/:id` | PDP — Detalhes do produto, seletor de cor/tamanho |
| `/carrinho` | Carrinho — Resumo do pedido + botão WhatsApp |

## Como rodar

```bash
# Instalar dependências
flutter pub get

# Rodar no Chrome (web)
flutter run -d chrome

# Rodar no dispositivo mobile conectado
flutter run
```

## Contato / Pedidos

WhatsApp: **(99) 98101-5834**
