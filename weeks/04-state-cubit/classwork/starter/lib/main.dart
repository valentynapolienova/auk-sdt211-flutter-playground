import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit_page.dart';
import 'local_page.dart';
import 'sign_in_cubit.dart';

void main() => runApp(const CampusLab());

class CampusLab extends StatelessWidget {
  const CampusLab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignInCubit(),
      child: MaterialApp(
        title: 'Campus sign-in lab',
        theme: ThemeData(colorSchemeSeed: const Color(0xFF594596)),
        home: const LabHome(),
      ),
    );
  }
}

class LabHome extends StatelessWidget {
  const LabHome({super.key});

  @override
  Widget build(BuildContext context) {
    void open(Widget page) {
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Campus sign-in lab')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Choose who owns the form state. Use the same address in each version.',
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => open(const LocalPage()),
            child: const Text('Route-owned setState'),
          ),
          OutlinedButton(
            onPressed: () => open(
              BlocProvider(
                create: (_) => SignInCubit(),
                child: const CubitPage(title: 'Route-owned Cubit'),
              ),
            ),
            child: const Text('Route-owned Cubit'),
          ),
          OutlinedButton(
            onPressed: () =>
                open(const CubitPage(title: 'Cubit above Navigator')),
            child: const Text('Cubit above Navigator'),
          ),
        ],
      ),
    );
  }
}
