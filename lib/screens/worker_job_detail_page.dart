import 'package:flutter/material.dart';
import '../theme.dart';
import 'chat_detail_screen.dart';

// ──────────────────────────────────────────────
// Worker Job Detail Page
// Shows project info + interactive timeline where
// the worker can mark milestones as done.
// ──────────────────────────────────────────────
class WorkerJobDetailPage extends StatefulWidget {
  final Map<String, dynamic> job;

  const WorkerJobDetailPage({super.key, required this.job});

  @override
  State<WorkerJobDetailPage> createState() => _WorkerJobDetailPageState();
}

class _WorkerJobDetailPageState extends State<WorkerJobDetailPage> {
  late Map<String, dynamic> _job;
  late List<Map<String, dynamic>> _timeline;

  @override
  void initState() {
    super.initState();
    _job = Map<String, dynamic>.from(widget.job);
    _timeline = (widget.job['timeline'] as List)
        .map((s) => Map<String, dynamic>.from(s as Map))
        .toList();
  }

  String _format(int amount) {
    return amount.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'),
      (m) => '${m[1]},',
    );
  }

  int get _doneCount => _timeline.where((s) => s['done'] == true).length;
  int get _totalSteps => _timeline.length;
  bool get _allDone => _doneCount == _totalSteps;

  String get _status {
    if (_allDone) return 'Completed';
    return _job['status'] as String;
  }

  /// Index of the next step the worker can mark as done.
  /// Returns -1 if all done.
  int get _nextPendingIndex {
    for (int i = 0; i < _timeline.length; i++) {
      if (_timeline[i]['done'] != true) return i;
    }
    return -1;
  }

  void _markStepDone(int index) {
    // TODO: call backend API
    setState(() {
      _timeline[index]['done'] = true;
      if (_allDone) {
        _job['status'] = 'Completed';
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Completed: ${_timeline[index]['step']}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _markJobComplete() {
    // TODO: call backend API
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Job marked as complete!'),
        duration: Duration(seconds: 2),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final status = _status;
    final bidAmount = _job['bidAmount'] as int;

    return Scaffold(
      backgroundColor: context.bg,

      // ── AppBar ──
      appBar: AppBar(
        backgroundColor: context.surface,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          'Job Details',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: context.onSurface,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.chat_bubble_outline, color: context.onSurface),
            tooltip: 'Chat with client',
            onPressed: () {
              final clientName = _job['clientName'] as String;
              final initials = clientName
                  .split(' ')
                  .map((w) => w.isNotEmpty ? w[0] : '')
                  .take(2)
                  .join();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatDetailScreen(
                    conversation: {
                      'id': _job['id'] as String,
                      'name': clientName,
                      'initials': initials,
                      'online': true,
                      'category': _job['category'] as String,
                    },
                  ),
                ),
              );
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: context.border, height: 1),
        ),
      ),

      // ── Sticky bottom: Mark Job as Complete ──
      bottomNavigationBar: _allDone
          ? Container(
              decoration: BoxDecoration(
                color: context.surface,
                border: Border(top: BorderSide(color: context.border)),
              ),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              child: FilledButton.icon(
                onPressed: _markJobComplete,
                icon: const Icon(Icons.check_circle_outline, size: 18),
                label: const Text(
                  'Mark Job as Complete',
                  style: TextStyle(fontSize: 15),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            )
          : null,

      // ── Body ──
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Project summary card ───
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: context.surface,
                border: Border.all(color: context.border),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _job['title'] as String,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: context.onSurface,
                          ),
                        ),
                      ),
                      _StatusChip(status: status),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${_job['category']}  ·  ${_job['clientName']}',
                    style: TextStyle(fontSize: 13, color: context.secondary),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      // Bid amount
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bid Amount',
                            style: TextStyle(fontSize: 11, color: context.secondary),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '\u20B9${_format(bidAmount)}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: context.onSurface,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 32),
                      // Start date
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Start Date',
                            style: TextStyle(fontSize: 11, color: context.secondary),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _job['startDate'] as String,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: context.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ─── Progress bar ───
            Row(
              children: [
                Text(
                  'Progress',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: context.onSurface,
                  ),
                ),
                const Spacer(),
                Text(
                  '$_doneCount of $_totalSteps steps',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: context.secondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: _totalSteps > 0 ? _doneCount / _totalSteps : 0,
                backgroundColor: context.border,
                color: _allDone ? Colors.green.shade600 : context.onSurface,
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 24),

            // ─── Timeline section ───
            Text(
              'Timeline',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: context.onSurface,
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(_timeline.length, (i) {
              final step = _timeline[i];
              final done = step['done'] == true;
              final isLast = i == _timeline.length - 1;
              final isNext = i == _nextPendingIndex;

              return _timelineStep(
                label: step['step'] as String,
                done: done,
                isLast: isLast,
                isNext: isNext,
                onMarkDone: isNext ? () => _markStepDone(i) : null,
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _timelineStep({
    required String label,
    required bool done,
    required bool isLast,
    required bool isNext,
    VoidCallback? onMarkDone,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Circle + connector
        Column(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done ? context.onSurface : context.border,
              ),
              child: done
                  ? const Icon(Icons.check, size: 12, color: Colors.white)
                  : null,
            ),
            if (!isLast)
              Container(
                width: 2,
                height: isNext ? 46 : 30,
                color: done ? context.onSurface : context.border,
              ),
          ],
        ),
        const SizedBox(width: 12),
        // Label + optional button
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: done ? FontWeight.w600 : FontWeight.w400,
                    color: done ? context.onSurface : context.secondary,
                  ),
                ),
                if (isNext && onMarkDone != null) ...[
                  const SizedBox(height: 6),
                  SizedBox(
                    height: 30,
                    child: OutlinedButton.icon(
                      onPressed: onMarkDone,
                      icon: const Icon(Icons.check, size: 14),
                      label: const Text(
                        'Mark as Done',
                        style: TextStyle(fontSize: 12),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: context.onSurface,
                        side: BorderSide(color: context.border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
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
        bg = context.isDark ? Colors.amber.shade900.withAlpha(80) : Colors.amber.shade50;
        fg = Colors.amber.shade800;
      case 'Starting Soon':
        bg = context.isDark ? Colors.blue.shade900.withAlpha(80) : Colors.blue.shade50;
        fg = Colors.blue.shade700;
      case 'Completed':
        bg = context.isDark ? Colors.green.shade900.withAlpha(80) : Colors.green.shade50;
        fg = Colors.green.shade700;
      default:
        bg = context.subtle;
        fg = context.secondary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        status,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }
}
