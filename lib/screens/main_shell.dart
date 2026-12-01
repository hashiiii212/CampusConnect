import 'package:flutter/material.dart';
import '../widgets/app_bottom_nav.dart';
import 'announcements_screen.dart';
import 'events_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

/// Hosts the four tabs behind the shared bottom navigation bar.
/// Tabs are kept alive (scroll position, selected filter) via IndexedStack.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _go(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: _index,
          children: [
            HomeScreen(onNavigate: _go),
            const EventsScreen(),
            const AnnouncementsScreen(),
            const ProfileScreen(),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNav(currentIndex: _index, onTap: _go),
    );
  }
}
