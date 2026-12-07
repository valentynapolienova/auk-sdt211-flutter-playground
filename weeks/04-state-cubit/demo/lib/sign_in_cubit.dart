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
    if (!state.canSubmit) return;
    if (state.emailError != null) {
      emit(state.at(Stage.invalid));
      return;
    }
    emit(state.at(Stage.sending));
    final sent = await sendLink(state.address);
    if (isClosed) return;
    emit(state.at(sent ? Stage.sent : Stage.failed));
  }
}
