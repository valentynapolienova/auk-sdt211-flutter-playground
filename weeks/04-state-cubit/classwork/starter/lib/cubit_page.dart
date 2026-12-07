import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'sign_in_cubit.dart';
import 'sign_in_form.dart';
import 'sign_in_state.dart';

class CubitPage extends StatelessWidget {
  const CubitPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignInCubit, SignInState>(
      listenWhen: (before, now) =>
          before.stage != now.stage && now.stage == Stage.sent,
      listener: (context, state) => showSentMessage(context),
      child: BlocBuilder<SignInCubit, SignInState>(
        builder: (context, state) {
          final cubit = context.read<SignInCubit>();
          return SignInForm(
            title: title,
            state: state,
            onEmailChanged: cubit.emailChanged,
            onSubmit: cubit.submit,
          );
        },
      ),
    );
  }
}
