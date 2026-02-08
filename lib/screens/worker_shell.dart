import 'package:flutter/material.dart';
import 'role_selection_screen.dart';
import 'worker_home_screen.dart';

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
    _WorkerBidsScreen(),
    _WorkerJobsScreen(),
    _WorkerProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      floatingActionButton: FloatingActionButton.small(
        heroTag: 'switchRole',
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
          );
        },
        backgroundColor: Colors.grey.shade200,
        elevation: 1,
        tooltip: 'Switch to Client',
        child: const Icon(Icons.swap_horiz, color: Colors.black87, size: 20),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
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

// ── Worker Bids ──
class _WorkerBidsScreen extends StatelessWidget {
  const _WorkerBidsScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: const Text(
          'My Bids',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: Colors.black87),
        ),
      ),
      body: Center(
        child: Text('Your placed bids will appear here', style: TextStyle(color: Colors.grey.shade500)),
      ),
    );
  }
}

// ── Worker Jobs ──
class _WorkerJobsScreen extends StatelessWidget {
  const _WorkerJobsScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: const Text(
          'Jobs',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: Colors.black87),
        ),
      ),
      body: Center(
        child: Text('Your active jobs will appear here', style: TextStyle(color: Colors.grey.shade500)),
      ),
    );
  }
}

// ── Worker Profile ──
class _WorkerProfileScreen extends StatelessWidget {
  const _WorkerProfileScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: const Text(
          'Profile',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: Colors.black87),
        ),
      ),
      body: Center(
        child: Text('Worker profile coming soon', style: TextStyle(color: Colors.grey.shade500)),
      ),
    );
  }
}
