import 'package:material_ui/material_ui.dart';

void main() => runApp(const QuizApp());

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kanji practice',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF316B52)),
      home: const QuizScreen(),
    );
  }
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  String? answer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Kanji practice')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      color: theme.colorScheme.secondaryContainer,
                      child: const Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          '上',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 72),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'What does this kanji mean?',
                      style: theme.textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    if (answer == null)
                      for (final choice in ['Up', 'Down'])
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: OutlinedButton(
                            onPressed: () => setState(() => answer = choice),
                            child: Text(choice),
                          ),
                        )
                    else ...[
                      Semantics(
                        liveRegion: true,
                        child: Text(
                          answer == 'Up'
                              ? 'Correct! 上 means up.'
                              : '上 means up.',
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: () => setState(() => answer = null),
                        child: Text(
                          answer == 'Up' ? 'Practice again' : 'Retry',
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
