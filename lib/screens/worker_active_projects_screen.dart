import 'package:flutter/material.dart';
import 'worker_job_detail_page.dart';

// ──────────────────────────────────────────────
// Dummy active jobs – swap with backend later
// These are projects the worker has been assigned to
// ──────────────────────────────────────────────
final List<Map<String, dynamic>> dummyActiveJobs = [
  {
    'id': 'J001',
    'title': 'Terrace Waterproofing',
    'category': 'Waterproofing',
    'clientName': 'Suresh D.',
    'bidAmount': 24500,
    'startDate': '5 Feb 2026',
    'status': 'In Progress',
    'timeline': [
      {'step': 'Material Procurement', 'done': true},
      {'step': 'Site Visit & Prep', 'done': true},
      {'step': 'Work Started', 'done': true},
      {'step': 'Membrane Application', 'done': false},
      {'step': 'Chemical Coating', 'done': false},
      {'step': 'Final Inspection', 'done': false},
    ],
  },
  {
    'id': 'J002',
    'title': 'Modular Kitchen Setup',
    'category': 'Kitchen Remodel',
    'clientName': 'Neha T.',
    'bidAmount': 105000,
    'startDate': '12 Feb 2026',
    'status': 'Starting Soon',
    'timeline': [
      {'step': 'Design Confirmation', 'done': false},
      {'step': 'Material Ordering', 'done': false},
      {'step': 'Demolition & Prep', 'done': false},
      {'step': 'Cabinet Installation', 'done': false},
      {'step': 'Countertop & Sink', 'done': false},
      {'step': 'Finishing & Handover', 'done': false},
    ],
  },
  {
    'id': 'J003',
    'title': 'Full Home Painting (3BHK)',
    'category': 'Painting',
    'clientName': 'Ramesh K.',
    'bidAmount': 32000,
    'startDate': '20 Jan 2026',
    'status': 'Completed',
    'timeline': [
      {'step': 'Color Selection', 'done': true},
      {'step': 'Surface Preparation', 'done': true},
      {'step': 'Primer Coat', 'done': true},
      {'step': 'First Coat', 'done': true},
      {'step': 'Final Coat', 'done': true},
      {'step': 'Touch-ups & Cleanup', 'done': true},
    ],
  },
  {
    'id': 'J004',
    'title': 'Bathroom Tile Replacement',
    'category': 'Bathroom Remodel',
    'clientName': 'Anita P.',
    'bidAmount': 18500,
    'startDate': '1 Feb 2026',
    'status': 'In Progress',
    'timeline': [
      {'step': 'Tile Selection & Purchase', 'done': true},
      {'step': 'Old Tile Removal', 'done': true},
      {'step': 'Surface Leveling', 'done': false},
      {'step': 'New Tile Laying', 'done': false},
      {'step': 'Grouting & Sealing', 'done': false},
    ],
  },
];

class WorkerActiveProjectsScreen extends StatelessWidget {
  const WorkerActiveProjectsScreen({super.key});

  String _format(int amount) {
    return amount.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'),
      (m) => '${m[1]},',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'My Jobs',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${dummyActiveJobs.length}',
                style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
              ),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.shade200, height: 1),
        ),
      ),
      body: dummyActiveJobs.isEmpty
          ? Center(
              child: Text(
                'No active jobs yet',
                style: TextStyle(color: Colors.grey.shade500),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: dummyActiveJobs.length,
              separatorBuilder: (_, __) =>
                  Divider(height: 1, color: Colors.grey.shade200, indent: 16, endIndent: 16),
              itemBuilder: (context, index) {
                final job = dummyActiveJobs[index];
                return _JobTile(job: job, format: _format);
              },
            ),
    );
  }
}

// ──────────────────────────────────────────────
// Job list tile
// ──────────────────────────────────────────────
class _JobTile extends StatelessWidget {
  final Map<String, dynamic> job;
  final String Function(int) format;

  const _JobTile({required this.job, required this.format});

  @override
  Widget build(BuildContext context) {
    final status = job['status'] as String;
    final timeline = job['timeline'] as List<Map<String, dynamic>>;
    final doneCount = timeline.where((s) => s['done'] == true).length;
    final totalSteps = timeline.length;
    final bidAmount = job['bidAmount'] as int;

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => WorkerJobDetailPage(job: job),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _iconBg(status),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                _statusIcon(status),
                color: _iconFg(status),
                size: 22,
              ),
            ),
            const SizedBox(width: 12),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          job['title'] as String,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      _StatusChip(status: status),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${job['category']}  ·  ${job['clientName']}',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        '\u20B9${format(bidAmount)}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Icon(Icons.calendar_today_outlined, size: 12, color: Colors.grey.shade500),
                      const SizedBox(width: 3),
                      Text(
                        job['startDate'] as String,
                        style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Progress indicator
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: totalSteps > 0 ? doneCount / totalSteps : 0,
                            backgroundColor: Colors.grey.shade200,
                            color: status == 'Completed'
                                ? Colors.green.shade600
                                : Colors.black87,
                            minHeight: 5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '$doneCount/$totalSteps steps',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 4),
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(Icons.chevron_right, color: Colors.grey.shade400),
            ),
          ],
        ),
      ),
    );
  }

  IconData _statusIcon(String status) {
    switch (status) {
      case 'In Progress':
        return Icons.engineering_outlined;
      case 'Starting Soon':
        return Icons.schedule;
      case 'Completed':
        return Icons.check_circle_outline;
      default:
        return Icons.work_outline;
    }
  }

  Color _iconBg(String status) {
    switch (status) {
      case 'In Progress':
        return Colors.amber.shade50;
      case 'Starting Soon':
        return Colors.blue.shade50;
      case 'Completed':
        return Colors.green.shade50;
      default:
        return Colors.grey.shade100;
    }
  }

  Color _iconFg(String status) {
    switch (status) {
      case 'In Progress':
        return Colors.amber.shade800;
      case 'Starting Soon':
        return Colors.blue.shade700;
      case 'Completed':
        return Colors.green.shade700;
      default:
        return Colors.grey.shade600;
    }
  }
}

// ──────────────────────────────────────────────
// Status chip
// ──────────────────────────────────────────────
class _StatusChip extends StatelessWidget {
  final String status;
  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;
    switch (status) {
      case 'In Progress':
        bg = Colors.amber.shade50;
        fg = Colors.amber.shade800;
      case 'Starting Soon':
        bg = Colors.blue.shade50;
        fg = Colors.blue.shade700;
      case 'Completed':
        bg = Colors.green.shade50;
        fg = Colors.green.shade700;
      default:
        bg = Colors.grey.shade100;
        fg = Colors.grey.shade700;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        status,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }
}
