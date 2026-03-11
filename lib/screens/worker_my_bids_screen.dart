import 'package:flutter/material.dart';
import '../theme.dart';
import 'worker_bid_status_page.dart';

// ──────────────────────────────────────────────
// Dummy "my bids" – swap with backend later
// These are projects the worker has already bid on
// ──────────────────────────────────────────────
final List<Map<String, dynamic>> dummyMyBids = [
  {
    'id': 'P001',
    'title': 'Custom Wooden Table',
    'category': 'Woodwork',
    'clientName': 'Dhruv S.',
    'clientBudget': 15000,
    'myBidAmount': 13500,
    'myTimeline': '5–7 days',
    'myNote': 'I have 8 years of teak woodwork experience. Can deliver in 5 days.',
    'bidPlacedAgo': '1 hr ago',
    'status': 'Pending',
    'deadline': 'Within 1 week',
    'totalBids': 4,
    'otherBidders': [
      {'name': 'Kumar Carpentry', 'amount': 14200, 'rating': 4.3, 'reviews': 67, 'timeline': '7–10 days'},
      {'name': 'Anil Woodworks', 'amount': 12800, 'rating': 4.1, 'reviews': 45, 'timeline': '6–8 days'},
      {'name': 'BuildPro Interiors', 'amount': 16000, 'rating': 4.6, 'reviews': 120, 'timeline': '4–6 days'},
    ],
  },
  {
    'id': 'P003',
    'title': 'Full Bathroom Renovation',
    'category': 'Bathroom Remodel',
    'clientName': 'Priya M.',
    'clientBudget': 75000,
    'myBidAmount': 68000,
    'myTimeline': '2 weeks',
    'myNote': 'Complete renovation including anti-skid tiles and premium fixtures.',
    'bidPlacedAgo': '5 hrs ago',
    'status': 'Pending',
    'deadline': 'Within 2 weeks',
    'totalBids': 8,
    'otherBidders': [
      {'name': 'HomeFix Solutions', 'amount': 72000, 'rating': 4.5, 'reviews': 89, 'timeline': '10–14 days'},
      {'name': 'Royal Bath Studio', 'amount': 65000, 'rating': 4.2, 'reviews': 56, 'timeline': '2–3 weeks'},
      {'name': 'Sharma Plumbing Co.', 'amount': 70500, 'rating': 4.4, 'reviews': 134, 'timeline': '12 days'},
      {'name': 'AquaBuild', 'amount': 78000, 'rating': 4.7, 'reviews': 201, 'timeline': '10 days'},
      {'name': 'Dream Interiors', 'amount': 82000, 'rating': 4.8, 'reviews': 178, 'timeline': '8–10 days'},
      {'name': 'QuickReno Experts', 'amount': 61000, 'rating': 3.9, 'reviews': 34, 'timeline': '3 weeks'},
      {'name': 'FixIt Bathrooms', 'amount': 73500, 'rating': 4.3, 'reviews': 98, 'timeline': '14 days'},
    ],
  },
  {
    'id': 'P005',
    'title': 'Modular Kitchen Setup',
    'category': 'Kitchen Remodel',
    'clientName': 'Neha T.',
    'clientBudget': 120000,
    'myBidAmount': 105000,
    'myTimeline': '3 weeks',
    'myNote': 'Acrylic finish with soft-close fittings. Hettich hardware included.',
    'bidPlacedAgo': '1 day ago',
    'status': 'Shortlisted',
    'deadline': 'Flexible',
    'totalBids': 6,
    'otherBidders': [
      {'name': 'ModKitchen Studio', 'amount': 115000, 'rating': 4.6, 'reviews': 145, 'timeline': '2–3 weeks'},
      {'name': 'Urban Kitchen Co.', 'amount': 98000, 'rating': 4.2, 'reviews': 78, 'timeline': '4 weeks'},
      {'name': 'HomeCraft Kitchens', 'amount': 108000, 'rating': 4.5, 'reviews': 112, 'timeline': '18 days'},
      {'name': 'DesignWala', 'amount': 125000, 'rating': 4.8, 'reviews': 210, 'timeline': '2 weeks'},
      {'name': 'BudgetBuild', 'amount': 89000, 'rating': 3.8, 'reviews': 23, 'timeline': '5 weeks'},
    ],
  },
  {
    'id': 'P006',
    'title': 'Terrace Waterproofing',
    'category': 'Waterproofing',
    'clientName': 'Suresh D.',
    'clientBudget': 28000,
    'myBidAmount': 24500,
    'myTimeline': '3–5 days',
    'myNote': 'APP membrane + Dr. Fixit chemical coating. 7 year warranty.',
    'bidPlacedAgo': '2 days ago',
    'status': 'Accepted',
    'deadline': 'Within 2 weeks',
    'totalBids': 5,
    'otherBidders': [
      {'name': 'AquaShield Pro', 'amount': 26000, 'rating': 4.4, 'reviews': 87, 'timeline': '4–6 days'},
      {'name': 'WaterStop India', 'amount': 22000, 'rating': 4.0, 'reviews': 45, 'timeline': '1 week'},
      {'name': 'SealTech', 'amount': 30000, 'rating': 4.7, 'reviews': 156, 'timeline': '3 days'},
      {'name': 'RoofGuard', 'amount': 27500, 'rating': 4.3, 'reviews': 67, 'timeline': '5 days'},
    ],
  },
  {
    'id': 'P007',
    'title': 'Full Home Painting (2BHK)',
    'category': 'Painting',
    'clientName': 'Kavitha R.',
    'clientBudget': 22000,
    'myBidAmount': 19500,
    'myTimeline': '4–5 days',
    'myNote': 'Asian Paints Royale, 2 coats + primer. Clean work guaranteed.',
    'bidPlacedAgo': '2 days ago',
    'status': 'Rejected',
    'deadline': 'Within 1 week',
    'totalBids': 7,
    'otherBidders': [
      {'name': 'Kapoor Painters', 'amount': 18000, 'rating': 4.5, 'reviews': 134, 'timeline': '3–4 days'},
      {'name': 'ColorSplash', 'amount': 20500, 'rating': 4.3, 'reviews': 89, 'timeline': '5 days'},
      {'name': 'PaintPro India', 'amount': 21000, 'rating': 4.1, 'reviews': 56, 'timeline': '4–6 days'},
      {'name': 'Fresh Coat Services', 'amount': 17500, 'rating': 4.4, 'reviews': 112, 'timeline': '3 days'},
      {'name': 'BrushMasters', 'amount': 23000, 'rating': 4.6, 'reviews': 178, 'timeline': '4 days'},
      {'name': 'QuickPaint', 'amount': 16000, 'rating': 3.7, 'reviews': 21, 'timeline': '1 week'},
    ],
  },
];

class WorkerMyBidsScreen extends StatelessWidget {
  const WorkerMyBidsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Group bids by status
    final pending = dummyMyBids.where((b) => b['status'] == 'Pending').toList();
    final shortlisted = dummyMyBids.where((b) => b['status'] == 'Shortlisted').toList();
    final accepted = dummyMyBids.where((b) => b['status'] == 'Accepted').toList();
    final rejected = dummyMyBids.where((b) => b['status'] == 'Rejected').toList();

    return Scaffold(
      backgroundColor: context.bg,
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'My Bids',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: context.onSurface,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: context.subtle,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${dummyMyBids.length}',
                style: TextStyle(fontSize: 11, color: context.secondary),
              ),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: context.border, height: 1),
        ),
      ),
      body: dummyMyBids.isEmpty
          ? Center(
              child: Text(
                "You haven't placed any bids yet",
                style: TextStyle(color: context.tertiary),
              ),
            )
          : ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                if (accepted.isNotEmpty)
                  _BidSection(label: 'Accepted', bids: accepted),
                if (shortlisted.isNotEmpty)
                  _BidSection(label: 'Shortlisted', bids: shortlisted),
                if (pending.isNotEmpty)
                  _BidSection(label: 'Pending', bids: pending),
                if (rejected.isNotEmpty)
                  _BidSection(label: 'Rejected', bids: rejected),
              ],
            ),
    );
  }
}

// ──────────────────────────────────────────────
// Section with label
// ──────────────────────────────────────────────
class _BidSection extends StatelessWidget {
  final String label;
  final List<Map<String, dynamic>> bids;
  const _BidSection({required this.label, required this.bids});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: context.onSurface,
                ),
              ),
              const SizedBox(width: 8),
              _StatusChip(status: label),
            ],
          ),
        ),
        ...bids.map((b) => _MyBidTile(bid: b)),
        Divider(height: 1, color: context.border),
      ],
    );
  }
}

// ──────────────────────────────────────────────
// Bid list tile
// ──────────────────────────────────────────────
class _MyBidTile extends StatelessWidget {
  final Map<String, dynamic> bid;
  const _MyBidTile({required this.bid});

  @override
  Widget build(BuildContext context) {
    final myAmount = bid['myBidAmount'] as int;
    final clientBudget = bid['clientBudget'] as int;
    final totalBids = bid['totalBids'] as int;
    final status = bid['status'] as String;

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => WorkerBidStatusPage(bid: bid),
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
                color: context.subtle,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                _statusIcon(status),
                color: context.secondary,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bid['title'] as String,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: context.onSurface,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${bid['category']}  ·  ${bid['clientName']}',
                    style: TextStyle(fontSize: 12, color: context.secondary),
                  ),
                  const SizedBox(height: 6),
                  // My bid vs budget
                  Row(
                    children: [
                      Text(
                        'Your bid: ₹${_format(myAmount)}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: context.onSurface,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '/ ₹${_format(clientBudget)}',
                        style: TextStyle(fontSize: 12, color: context.tertiary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.people_outline, size: 13, color: context.tertiary),
                      const SizedBox(width: 4),
                      Text(
                        '$totalBids total bids',
                        style: TextStyle(fontSize: 11, color: context.tertiary),
                      ),
                      const SizedBox(width: 10),
                      Icon(Icons.schedule, size: 13, color: context.tertiary),
                      const SizedBox(width: 3),
                      Text(
                        bid['bidPlacedAgo'] as String,
                        style: TextStyle(fontSize: 11, color: context.tertiary),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Icon(Icons.chevron_right, color: context.tertiary),
          ],
        ),
      ),
    );
  }

  IconData _statusIcon(String status) {
    switch (status) {
      case 'Accepted':
        return Icons.check_circle_outline;
      case 'Shortlisted':
        return Icons.star_outline;
      case 'Rejected':
        return Icons.cancel_outlined;
      default:
        return Icons.hourglass_empty;
    }
  }

  String _format(int amount) {
    return amount.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'),
      (m) => '${m[1]},',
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
      case 'Pending':
        bg = context.isDark ? Colors.amber.shade900.withAlpha(80) : Colors.amber.shade50;
        fg = Colors.amber.shade800;
      case 'Shortlisted':
        bg = context.isDark ? Colors.blue.shade900.withAlpha(80) : Colors.blue.shade50;
        fg = Colors.blue.shade700;
      case 'Accepted':
        bg = context.isDark ? Colors.green.shade900.withAlpha(80) : Colors.green.shade50;
        fg = Colors.green.shade700;
      case 'Rejected':
        bg = context.isDark ? Colors.red.shade900.withAlpha(80) : Colors.red.shade50;
        fg = Colors.red.shade700;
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
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }
}
