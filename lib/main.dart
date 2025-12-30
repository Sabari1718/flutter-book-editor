import 'package:flutter/material.dart';
import 'editor/editor_page.dart';
import 'editor_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: EditorPage(),
    );
  }
}
