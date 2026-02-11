import 'package:flutter/material.dart';
import 'package:test_thems/text_theme.dart';
import 'package:test_thems/theme.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final MaterialTheme theme = MaterialTheme(buildTextTheme());

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: theme.light(), // Light mode
      darkTheme: theme.dark(), // Dark mode
      themeMode: ThemeMode.system, // يمشي حسب الجهاز

      home: const Scaffold(body: Center(child: Text("Hello Material 3"))),
    );
  }
}
