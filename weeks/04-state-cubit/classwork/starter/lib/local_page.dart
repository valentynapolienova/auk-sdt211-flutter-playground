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
    // TODO(classwork): Validate the draft, send once, then publish the outcome.
    // Use form and setState. After awaiting the fake, check mounted.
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
