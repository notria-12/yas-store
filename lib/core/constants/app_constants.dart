class AppConstants {
  static const String storeName = 'YAS Store';
  static const String whatsappNumber = '5599981015834';
  static const String whatsappBaseUrl = 'https://wa.me/$whatsappNumber';

  static String whatsappUrl(String message) {
    final encoded = Uri.encodeComponent(message);
    return '$whatsappBaseUrl?text=$encoded';
  }

  static String buildCartMessage(List<Map<String, dynamic>> items, double total) {
    final buffer = StringBuffer();
    buffer.writeln('Olá! Gostaria de fazer um pedido na YAS Store:');
    buffer.writeln('');
    for (final item in items) {
      buffer.writeln('• ${item['name']} — Tam: ${item['size']} | Cor: ${item['color']} | Qtd: ${item['qty']} | R\$ ${item['price']}');
    }
    buffer.writeln('');
    buffer.writeln('Total: R\$ ${total.toStringAsFixed(2)}');
    buffer.writeln('');
    buffer.writeln('Aguardo confirmação. Obrigado(a)!');
    return buffer.toString();
  }

  static String buildProductMessage(String name, String size, String color, double price) {
    return 'Olá! Tenho interesse no produto:\n\n'
        '• $name\n'
        '• Tamanho: $size\n'
        '• Cor: $color\n'
        '• Preço: R\$ ${price.toStringAsFixed(2)}\n\n'
        'Poderia me ajudar com mais informações?';
  }
}
