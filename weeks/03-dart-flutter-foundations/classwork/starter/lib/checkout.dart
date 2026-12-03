import 'package:material_ui/material_ui.dart';

const lattePhoto = 'assets/iced_oat_latte.jpg';
const lattePrice = 85;

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({
    super.key,
    required this.initialQuantity,
    required this.onQuantityChanged,
    required this.onOrderPlaced,
  });

  final int initialQuantity;
  final ValueChanged<int> onQuantityChanged;
  final VoidCallback onOrderPlaced;

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  late int quantity = widget.initialQuantity;
  bool confirmed = false;

  void changeQuantity(int value) {
    setState(() => quantity = value);
    widget.onQuantityChanged(value);
  }

  void placeOrder() {
    setState(() => confirmed = true);
    widget.onOrderPlaced();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Common Room')),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Semantics(
                  liveRegion: true,
                  header: true,
                  child: Text(
                    confirmed ? 'Order confirmed' : 'Your order',
                    style: text.headlineLarge,
                  ),
                ),
                if (confirmed) const Text('See you at the library café.'),
                const SizedBox(height: 28),
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        lattePhoto,
                        width: 72,
                        height: 72,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Iced oat latte', style: text.titleMedium),
                          const Text('₴85 each'),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('Pickup time'),
                const SizedBox(height: 18),
                const Text(
                  'Today, 12:40',
                  style: TextStyle(fontSize: 12, color: Color(0xFF8A7C70)),
                ),
                const Divider(height: 32),
                Row(
                  children: [
                    const Expanded(child: Text('Quantity')),
                    if (!confirmed)
                      QuantityButton(
                        label: 'Decrease quantity',
                        icon: Icons.remove,
                        action: quantity > 1
                            ? () => changeQuantity(quantity - 1)
                            : null,
                      ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text('$quantity'),
                    ),
                    if (!confirmed)
                      QuantityButton(
                        label: 'Increase quantity',
                        icon: Icons.add,
                        action: () => changeQuantity(quantity + 1),
                      ),
                  ],
                ),
                const Divider(height: 32),
                Row(
                  children: [
                    Expanded(child: Text('Total', style: text.titleMedium)),
                    Text('₴${quantity * lattePrice}', style: text.titleLarge),
                  ],
                ),
                const SizedBox(height: 28),
                FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back to menu'),
                ),
                if (!confirmed)
                  TextButton(
                    onPressed: placeOrder,
                    child: const Text('Place order'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class QuantityButton extends StatelessWidget {
  const QuantityButton({
    super.key,
    required this.label,
    required this.icon,
    required this.action,
  });
  final String label;
  final IconData icon;
  final VoidCallback? action;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: label,
      onPressed: action,
      icon: Icon(icon, size: 16),
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 30, height: 30),
      style: IconButton.styleFrom(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
