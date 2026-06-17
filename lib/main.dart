import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/basics_screen.dart';
import 'screens/news_screen.dart';
import 'screens/cve_screen.dart';
import 'screens/glossary_screen.dart';

void main() {
  runApp(const AsgApp());
}

class AsgApp extends StatelessWidget {
  const AsgApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ASecurityGuru',
      theme: AppTheme.light(),
      home: const RootNav(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class RootNav extends StatefulWidget {
  const RootNav({super.key});
  @override
  State<RootNav> createState() => _RootNavState();
}

class _RootNavState extends State<RootNav> {
  int _index = 0;

  static const List<Widget> _screens = [
    BasicsScreen(),
    NewsScreen(),
    CveScreen(),
    GlossaryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        backgroundColor: Colors.white,
        indicatorColor: AppColors.amber.withOpacity(0.25),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.shield_outlined), label: 'Basics'),
          NavigationDestination(icon: Icon(Icons.newspaper_outlined), label: 'News'),
          NavigationDestination(icon: Icon(Icons.bug_report_outlined), label: 'CVEs'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'Glossary'),
        ],
      ),
    );
  }
}
