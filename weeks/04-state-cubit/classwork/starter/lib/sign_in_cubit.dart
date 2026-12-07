import 'package:flutter_bloc/flutter_bloc.dart';

import 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit({this.sendLink = sendDemoLink}) : super(const SignInState());

  final Future<bool> Function(String) sendLink;

  void emailChanged(String text) {
    if (state.stage == Stage.sending) return;
    emit(SignInState(email: text));
  }

  Future<void> submit() async {
    // TODO(classwork): Validate the draft, send once, then publish the outcome.
    // Use state and emit. After awaiting the fake, check isClosed.
  }
}
