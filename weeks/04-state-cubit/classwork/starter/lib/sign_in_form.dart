import 'package:material_ui/material_ui.dart';

import 'sign_in_state.dart';

void showSentMessage(BuildContext context) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(const SnackBar(content: Text('Demo request completed.')));
}

class SignInForm extends StatefulWidget {
  const SignInForm({
    super.key,
    required this.title,
    required this.state,
    required this.onEmailChanged,
    required this.onSubmit,
  });

  final String title;
  final SignInState state;
  final ValueChanged<String> onEmailChanged;
  final VoidCallback onSubmit;

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  bool showExamples = false;

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              'Get a sign-in link',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const Text('Practice form. The email service is simulated.'),
            const SizedBox(height: 24),
            TextFormField(
              initialValue: state.email,
              keyboardType: TextInputType.emailAddress,
              enabled: state.stage != Stage.sending,
              onChanged: widget.onEmailChanged,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                labelText: 'Email address',
                errorText: state.stage == Stage.invalid
                    ? state.emailError
                    : null,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: state.canSubmit ? widget.onSubmit : null,
              child: Text(switch (state.stage) {
                Stage.sending => 'Sending…',
                Stage.sent => 'Link requested',
                Stage.failed => 'Try again',
                _ => 'Send link',
              }),
            ),
            if (state.stage == Stage.failed)
              const Text(
                'The demo service is unavailable. Try again or edit the address.',
              ),
            if (state.stage == Stage.sent)
              Text('Demo link requested for ${state.address}.'),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => setState(() => showExamples = !showExamples),
              child: Text(showExamples ? 'Hide examples' : 'Show examples'),
            ),
            if (showExamples)
              const Text(
                'lee@campus.test succeeds. offline@campus.test fails.',
              ),
            OutlinedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => Scaffold(
                    appBar: AppBar(title: const Text('Help')),
                    body: const Padding(
                      padding: EdgeInsets.all(24),
                      child: Text('Return to the form with the Back arrow.'),
                    ),
                  ),
                ),
              ),
              child: const Text('Open help'),
            ),
          ],
        ),
      ),
    );
  }
}
