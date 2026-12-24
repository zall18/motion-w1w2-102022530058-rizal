import 'package:flutter/material.dart';
import 'package:tugas_week_1_2/data/catalog_data.dart';
import 'package:tugas_week_1_2/pages/catalog_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: catalogCopy.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F3EE),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF1F1D1A),
          secondary: Color(0xFF8C4327),
          surface: Color(0xFFFFFFFF),
        ),
      ),
      home: const CatalogPage(),
    );
  }
}
