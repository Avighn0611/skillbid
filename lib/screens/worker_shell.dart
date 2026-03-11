import 'package:flutter/material.dart';
import '../theme.dart';
import 'worker_home_screen.dart';
import 'worker_my_bids_screen.dart';
import 'worker_active_projects_screen.dart';
import 'worker_profile_screen.dart';

// ──────────────────────────────────────────────
// Worker side – placeholder screens
// Replace with real screens as you build them
// ──────────────────────────────────────────────

class WorkerShell extends StatefulWidget {
  const WorkerShell({super.key});

  @override
  State<WorkerShell> createState() => _WorkerShellState();
}

class _WorkerShellState extends State<WorkerShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    WorkerHomeScreen(),
    WorkerMyBidsScreen(),
    WorkerActiveProjectsScreen(),
    WorkerProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: context.surface,
        selectedItemColor: context.teal,
        unselectedItemColor: context.tertiary,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.gavel), label: 'My Bids'),
          BottomNavigationBarItem(icon: Icon(Icons.work_outline), label: 'Jobs'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
