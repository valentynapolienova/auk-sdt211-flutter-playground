enum Stage { editing, invalid, sending, failed, sent }

class SignInState {
  const SignInState({this.email = '', this.stage = Stage.editing});

  final String email;
  final Stage stage;

  // Trimming on submission leaves the cursor and typed draft alone.
  String get address => email.trim();
  bool get canSubmit => stage != Stage.sending && stage != Stage.sent;

  String? get emailError {
    if (address.isEmpty) return 'Enter your email.';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(address)) {
      return 'Enter an address like lee@campus.test.';
    }
    return null;
  }

  SignInState at(Stage next) => SignInState(email: email, stage: next);
}

Future<bool> sendDemoLink(String address) async {
  await Future<void>.delayed(const Duration(milliseconds: 900));
  return address.toLowerCase() != 'offline@campus.test';
}
