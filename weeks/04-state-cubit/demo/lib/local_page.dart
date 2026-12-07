import 'package:material_ui/material_ui.dart';

import 'sign_in_form.dart';
import 'sign_in_state.dart';

class LocalPage extends StatefulWidget {
  const LocalPage({super.key});

  @override
  State<LocalPage> createState() => _LocalPageState();
}

class _LocalPageState extends State<LocalPage> {
  SignInState form = const SignInState();

  void emailChanged(String text) {
    if (form.stage == Stage.sending) return;
    setState(() => form = SignInState(email: text));
  }

  Future<void> submit() async {
    if (!form.canSubmit) return;
    if (form.emailError != null) {
      setState(() => form = form.at(Stage.invalid));
      return;
    }
    setState(() => form = form.at(Stage.sending));
    final sent = await sendDemoLink(form.address);
    if (!mounted) return;
    setState(() => form = form.at(sent ? Stage.sent : Stage.failed));
    if (sent) showSentMessage(context);
  }

  @override
  Widget build(BuildContext context) {
    return SignInForm(
      title: 'Route-owned setState',
      state: form,
      onEmailChanged: emailChanged,
      onSubmit: submit,
    );
  }
}
