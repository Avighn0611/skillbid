import 'package:flutter/material.dart';

// ──────────────────────────────────────────────
// Dummy projects – swap with backend later
// ──────────────────────────────────────────────
final List<Map<String, dynamic>> dummyUpForBid = [
  {
    'title': 'Custom Wooden Table',
    'category': 'Woodwork',
    'budget': '₹8,000–₹18,000',
    'postedAgo': '2 hrs ago',
    'bidsReceived': 3,
    'deadline': 'Within 1 week',
  },
  {
    'title': 'Full Bathroom Plumbing',
    'category': 'Plumbing',
    'budget': '₹10,000–₹25,000',
    'postedAgo': '5 hrs ago',
    'bidsReceived': 1,
    'deadline': 'Within 2 weeks',
  },
  {
    'title': 'LED Lighting Setup',
    'category': 'Electrical',
    'budget': '₹5,000–₹15,000',
    'postedAgo': '1 day ago',
    'bidsReceived': 0,
    'deadline': 'Within 3 days',
  },
  {
    'title': 'Terrace Waterproofing',
    'category': 'Waterproofing',
    'budget': '₹15,000–₹40,000',
    'postedAgo': '1 day ago',
    'bidsReceived': 5,
    'deadline': 'Flexible',
  },
];

final List<Map<String, dynamic>> dummyBidded = [
  {
    'title': 'Modular Kitchen Setup',
    'category': 'Kitchen Remodel',
    'budget': '₹60,000–₹2,00,000',
    'bidAmount': '₹85,000',
    'contractor': 'ModKitchen Studio',
    'status': 'In Progress',
    'startedOn': '28 Jan 2026',
  },
  {
    'title': 'Living Room Makeover',
    'category': 'Interior Design',
    'budget': '₹50,000–₹1,50,000',
    'bidAmount': '₹72,000',
    'contractor': 'Dream Interiors',
    'status': 'Contractor Assigned',
    'startedOn': '1 Feb 2026',
  },
  {
    'title': 'Exterior Painting',
    'category': 'Painting',
    'budget': '₹25,000–₹60,000',
    'bidAmount': '₹34,500',
    'contractor': 'Kapoor Painters',
    'status': 'Completed',
    'startedOn': '15 Jan 2026',
  },
];

// ──────────────────────────────────────────────
// Active Projects Screen
// ──────────────────────────────────────────────
class ActiveProjectsScreen extends StatefulWidget {
  const ActiveProjectsScreen({super.key});

  @override
  State<ActiveProjectsScreen> createState() => _ActiveProjectsScreenState();
}

class _ActiveProjectsScreenState extends State<ActiveProjectsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: const Text(
          'Active Projects',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Column(
            children: [
              TabBar(
                controller: _tabCtrl,
                labelColor: Colors.black87,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.black87,
                indicatorWeight: 2,
                labelStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                tabs: [
                  Tab(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Up for Bid'),
                        const SizedBox(width: 6),
                        _countBadge(dummyUpForBid.length),
                      ],
                    ),
                  ),
                  Tab(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Bidded'),
                        const SizedBox(width: 6),
                        _countBadge(dummyBidded.length),
                      ],
                    ),
                  ),
                ],
              ),
              Container(color: Colors.grey.shade200, height: 1),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          // Tab 1: Up for Bid
          dummyUpForBid.isEmpty
              ? _emptyState('No projects up for bid yet')
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: dummyUpForBid.length,
                  separatorBuilder: (_, __) =>
                      Divider(height: 1, color: Colors.grey.shade200),
                  itemBuilder: (context, i) =>
                      _UpForBidTile(project: dummyUpForBid[i]),
                ),

          // Tab 2: Bidded
          dummyBidded.isEmpty
              ? _emptyState('No bidded projects yet')
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: dummyBidded.length,
                  separatorBuilder: (_, __) =>
                      Divider(height: 1, color: Colors.grey.shade200),
                  itemBuilder: (context, i) =>
                      _BiddedTile(project: dummyBidded[i]),
                ),
        ],
      ),
    );
  }

  Widget _countBadge(int count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '$count',
        style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
      ),
    );
  }

  Widget _emptyState(String message) {
    return Center(
      child: Text(message, style: TextStyle(color: Colors.grey.shade500)),
    );
  }
}

// ──────────────────────────────────────────────
// Up for Bid tile
// ──────────────────────────────────────────────
class _UpForBidTile extends StatelessWidget {
  final Map<String, dynamic> project;
  const _UpForBidTile({required this.project});

  @override
  Widget build(BuildContext context) {
    final bids = project['bidsReceived'] as int;

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => _ProjectStatusPage(project: project, isBidded: false),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            // Category icon
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.assignment_outlined, color: Colors.grey.shade600),
            ),
            const SizedBox(width: 12),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project['title'] as String,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${project['category']}  ·  ${project['budget']}',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Text(
                        '$bids bid${bids == 1 ? '' : 's'} received',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: bids > 0 ? Colors.black87 : Colors.grey.shade500,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '·  ${project['postedAgo']}',
                        style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Icon(Icons.chevron_right, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Bidded tile
// ──────────────────────────────────────────────
class _BiddedTile extends StatelessWidget {
  final Map<String, dynamic> project;
  const _BiddedTile({required this.project});

  @override
  Widget build(BuildContext context) {
    final status = project['status'] as String;

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => _ProjectStatusPage(project: project, isBidded: true),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            // Icon
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                status == 'Completed'
                    ? Icons.check_circle_outline
                    : Icons.handshake_outlined,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(width: 12),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project['title'] as String,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${project['contractor']}  ·  ${project['bidAmount']}',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 3),
                  _StatusChip(status: status),
                ],
              ),
            ),

            Icon(Icons.chevron_right, color: Colors.grey.shade400),
          ],
        ),
      ),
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
        bg = Colors.amber.shade50;
        fg = Colors.amber.shade800;
      case 'Contractor Assigned':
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
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Project Status Detail Page
// ──────────────────────────────────────────────
class _ProjectStatusPage extends StatelessWidget {
  final Map<String, dynamic> project;
  final bool isBidded;

  const _ProjectStatusPage({required this.project, required this.isBidded});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Project Status',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.shade200, height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Project title card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project['title'] as String,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    project['category'] as String,
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                  if (isBidded) ...[
                    const SizedBox(height: 10),
                    _StatusChip(status: project['status'] as String),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Details
            _detailRow('Budget', project['budget'] as String),
            if (isBidded) ...[
              _detailRow('Accepted Bid', project['bidAmount'] as String),
              _detailRow('Contractor', project['contractor'] as String),
              _detailRow('Started on', project['startedOn'] as String),
            ] else ...[
              _detailRow('Bids Received', '${project['bidsReceived']}'),
              _detailRow('Posted', project['postedAgo'] as String),
              _detailRow('Deadline', project['deadline'] as String),
            ],

            if (!isBidded && (project['bidsReceived'] as int) > 0) ...[
              const SizedBox(height: 24),
              const Text(
                'Bids',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              ...List.generate(
                project['bidsReceived'] as int,
                (i) => _bidCard(i),
              ),
            ],

            if (isBidded) ...[
              const SizedBox(height: 24),
              const Text(
                'Timeline',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              _timelineStep('Project posted', true),
              _timelineStep('Bids received', true),
              _timelineStep('Contractor assigned', true),
              _timelineStep(
                'Work in progress',
                project['status'] == 'In Progress' ||
                    project['status'] == 'Completed',
              ),
              _timelineStep('Completed', project['status'] == 'Completed'),
            ],
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _bidCard(int index) {
    final names = [
      'Rajesh Woodworks',
      'Kumar Interiors',
      'Anil Carpentry',
      'BuildPro Services',
      'FixIt Solutions',
    ];
    final amounts = ['₹9,500', '₹11,200', '₹8,800', '₹13,000', '₹10,500'];

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.grey.shade200,
            child: Text(
              names[index % names.length].substring(0, 1),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  names[index % names.length],
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.star, size: 12, color: Colors.amber),
                    const SizedBox(width: 3),
                    Text(
                      '${4.2 + (index * 0.15)}',
                      style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            amounts[index % amounts.length],
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.chevron_right, size: 18, color: Colors.grey.shade400),
        ],
      ),
    );
  }

  Widget _timelineStep(String label, bool done) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done ? Colors.black87 : Colors.grey.shade300,
              ),
              child: done
                  ? const Icon(Icons.check, size: 12, color: Colors.white)
                  : null,
            ),
            Container(
              width: 2,
              height: 30,
              color: done ? Colors.black87 : Colors.grey.shade300,
            ),
          ],
        ),
        const SizedBox(width: 12),
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: done ? FontWeight.w600 : FontWeight.w400,
              color: done ? Colors.black87 : Colors.grey.shade500,
            ),
          ),
        ),
      ],
    );
  }
}
