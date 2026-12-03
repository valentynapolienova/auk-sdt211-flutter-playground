import 'package:material_ui/material_ui.dart';

import 'checkout.dart';

void main() => runApp(const CafeApp());

class CafeApp extends StatelessWidget {
  const CafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const cream = Color(0xFFFBF5EA);
    const espresso = Color(0xFF49362D);
    final colors = ColorScheme.fromSeed(seedColor: espresso)
        .copyWith(primary: espresso, surface: cream, onSurface: espresso);
    return MaterialApp(
      title: 'Common Room',
      theme: ThemeData(colorScheme: colors, scaffoldBackgroundColor: cream),
      home: const CafeMenu(),
    );
  }
}

class CafeMenu extends StatefulWidget {
  const CafeMenu({super.key});

  @override
  State<CafeMenu> createState() => _CafeMenuState();
}

class _CafeMenuState extends State<CafeMenu> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Common Room')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text('Library café', style: text.headlineLarge),
              const SizedBox(height: 24),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  lattePhoto,
                  height: 180,
                  fit: BoxFit.cover,
                  semanticLabel: 'Iced oat latte',
                ),
              ),
              const SizedBox(height: 16),
              Text('Iced oat latte', style: text.titleLarge),
              const Text('Espresso, oat milk and ice · ₴85'),
              const SizedBox(height: 28),
              FilledButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CheckoutPage(
                      initialQuantity: quantity,
                      onQuantityChanged: (value) => quantity = value,
                      onOrderPlaced: () => quantity = 1,
                    ),
                  ),
                ),
                child: const Text('Review order'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
