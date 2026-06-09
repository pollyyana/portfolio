import 'package:flutter/material.dart';
import 'package:portfolio/app/view/portfolio_page.dart';

class Portfolio extends StatelessWidget {
  const Portfolio({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meu portfolio',
       theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF0D0D12),
        fontFamily: 'Inter',
        colorScheme: const ColorScheme.dark(
          primary: Colors.deepPurpleAccent,
          surface: Color(0xFF13131A),
        ),
      ),
      home: const PortfolioPage(),

    );
  }
}
