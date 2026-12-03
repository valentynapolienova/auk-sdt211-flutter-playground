import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Your booking lab is running. Open the classwork brief and use the shared prompt to build this screen.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    ),
  );
}
