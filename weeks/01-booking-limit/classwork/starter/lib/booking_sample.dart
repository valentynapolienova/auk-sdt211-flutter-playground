import 'package:material_ui/material_ui.dart';

void main() => runApp(const MaterialApp(home: BookingSample()));

class BookingSample extends StatefulWidget {
  const BookingSample({super.key});

  @override
  State<BookingSample> createState() => _BookingSampleState();
}

class _BookingSampleState extends State<BookingSample> {
  int remaining = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campus poetry reading')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Seats remaining: $remaining'),
            if (remaining <= 0) const Text('Sold out'),
            FilledButton(
              onPressed: remaining >= 0
                  ? () => setState(() => remaining--)
                  : null,
              child: const Text('Reserve a seat'),
            ),
          ],
        ),
      ),
    );
  }
}
