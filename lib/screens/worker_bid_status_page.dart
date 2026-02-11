import 'package:flutter/material.dart';

// ──────────────────────────────────────────────
// Worker Bid Status Page
// Shows project details, worker's own bid, and
// all active bids on the project.
// ──────────────────────────────────────────────
class WorkerBidStatusPage extends StatefulWidget {
  final Map<String, dynamic> bid;

  const WorkerBidStatusPage({super.key, required this.bid});

  @override
  State<WorkerBidStatusPage> createState() => _WorkerBidStatusPageState();
}

class _WorkerBidStatusPageState extends State<WorkerBidStatusPage> {
  late Map<String, dynamic> _bid;

  @override
  void initState() {
    super.initState();
    // Copy so we can update locally (swap with backend later)
    _bid = Map<String, dynamic>.from(widget.bid);
  }

  String _format(int amount) {
    return amount.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'),
      (m) => '${m[1]},',
    );
  }

  bool get _canUpdate {
    final status = _bid['status'] as String;
    return status == 'Pending' || status == 'Shortlisted';
  }

  @override
  Widget build(BuildContext context) {
    final status = _bid['status'] as String;
    final myAmount = _bid['myBidAmount'] as int;
    final clientBudget = _bid['clientBudget'] as int;
    final totalBids = _bid['totalBids'] as int;
    final otherBidders = _bid['otherBidders'] as List<Map<String, dynamic>>;

    // Combine worker's bid + others, sorted by amount
    final allBids = <Map<String, dynamic>>[
      {
        'name': 'You',
        'amount': myAmount,
        'rating': null,
        'reviews': null,
        'timeline': _bid['myTimeline'],
        'isMe': true,
      },
      ...otherBidders.map((b) => {...b, 'isMe': false}),
    ];
    allBids.sort((a, b) => (a['amount'] as int).compareTo(b['amount'] as int));

    return Scaffold(
      backgroundColor: Colors.white,

      // ── AppBar ──
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Bid Status',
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

      // ── Sticky bottom: Update Bid ──
      bottomNavigationBar: _canUpdate
          ? Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey.shade200)),
              ),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              child: FilledButton.icon(
                onPressed: () => _showUpdateBidSheet(context),
                icon: const Icon(Icons.edit_outlined, size: 18),
                label: const Text('Update My Bid', style: TextStyle(fontSize: 15)),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.black87,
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
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _bid['title'] as String,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      _StatusChip(status: status),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${_bid['category']}  ·  ${_bid['clientName']}',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.schedule, size: 14, color: Colors.grey.shade500),
                      const SizedBox(width: 4),
                      Text(
                        'Deadline: ${_bid['deadline']}',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ─── Your Bid card ───
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.teal.shade50.withValues(alpha: 0.5),
                border: Border.all(color: Colors.teal.shade200),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        'Your Bid',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                      const Spacer(),
                      Icon(Icons.schedule, size: 13, color: Colors.grey.shade500),
                      const SizedBox(width: 4),
                      Text(
                        _bid['bidPlacedAgo'] as String,
                        style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      // Amount
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Amount',
                            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '\u20B9${_format(myAmount)}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 32),
                      // Timeline
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Timeline',
                            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _bid['myTimeline'] as String,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (_bid['myNote'] != null && (_bid['myNote'] as String).isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      _bid['myNote'] as String,
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.4,
                        color: Colors.grey.shade700,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ─── Stats row ───
            Row(
              children: [
                Expanded(
                  child: _statBox(
                    'Client Budget',
                    '\u20B9${_format(clientBudget)}',
                    Icons.account_balance_wallet_outlined,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _statBox(
                    'Total Bids',
                    '$totalBids',
                    Icons.people_outline,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ─── Active Bids section ───
            Row(
              children: [
                const Text(
                  'All Bids',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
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
                    '${allBids.length}',
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Sorted by bid amount (lowest first)',
              style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
            ),
            const SizedBox(height: 12),

            ...allBids.map((b) => _BidderCard(bidder: b, format: _format)),
          ],
        ),
      ),
    );
  }

  // ──────────────────────────────────────────
  // Stat box
  // ──────────────────────────────────────────
  Widget _statBox(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey.shade500),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────
  // Update bid bottom sheet
  // ──────────────────────────────────────────
  void _showUpdateBidSheet(BuildContext context) {
    final amountCtrl = TextEditingController(
      text: '${_bid['myBidAmount']}',
    );
    final noteCtrl = TextEditingController(
      text: _bid['myNote'] as String? ?? '',
    );
    String? selectedTimeline = _bid['myTimeline'] as String?;

    const timelineOptions = [
      '1–2 days',
      '3–5 days',
      '5–7 days',
      '1 week',
      '2 weeks',
      '3 weeks',
      '3+ weeks',
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                20 + MediaQuery.of(ctx).viewInsets.bottom,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Update Your Bid',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Client budget: \u20B9${_format(_bid['clientBudget'] as int)}',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 20),

                  // Bid amount
                  const Text(
                    'New bid amount (\u20B9)',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: amountCtrl,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      prefixText: '\u20B9 ',
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Timeline
                  const Text(
                    'Estimated completion time',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    value: timelineOptions.contains(selectedTimeline)
                        ? selectedTimeline
                        : null,
                    isExpanded: true,
                    style: const TextStyle(fontSize: 13, color: Colors.black87),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                    hint: Text('Select', style: TextStyle(color: Colors.grey.shade400)),
                    items: timelineOptions
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) => setSheetState(() => selectedTimeline = v),
                  ),
                  const SizedBox(height: 16),

                  // Note
                  const Text(
                    'Update note (optional)',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: noteCtrl,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Any additional note...',
                      hintStyle: TextStyle(fontSize: 13, color: Colors.grey.shade400),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Submit
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        final newAmount = int.tryParse(amountCtrl.text.trim());
                        if (newAmount == null || newAmount <= 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Please enter a valid amount')),
                          );
                          return;
                        }

                        // TODO: call backend API to update bid
                        setState(() {
                          _bid['myBidAmount'] = newAmount;
                          if (selectedTimeline != null) {
                            _bid['myTimeline'] = selectedTimeline;
                          }
                          _bid['myNote'] = noteCtrl.text.trim();
                        });

                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Bid updated to \u20B9${_format(newAmount)}',
                            ),
                          ),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.black87,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text(
                        'Update Bid',
                        style: TextStyle(fontSize: 15),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

// ──────────────────────────────────────────────
// Bidder card
// ──────────────────────────────────────────────
class _BidderCard extends StatelessWidget {
  final Map<String, dynamic> bidder;
  final String Function(int) format;

  const _BidderCard({required this.bidder, required this.format});

  @override
  Widget build(BuildContext context) {
    final isMe = bidder['isMe'] == true;
    final amount = bidder['amount'] as int;
    final name = bidder['name'] as String;
    final timeline = bidder['timeline'] as String;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(
          color: isMe ? Colors.teal.shade300 : Colors.grey.shade300,
        ),
        borderRadius: BorderRadius.circular(10),
        color: isMe ? Colors.teal.shade50.withValues(alpha: 0.4) : null,
      ),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 18,
            backgroundColor: isMe ? Colors.teal.shade100 : Colors.grey.shade200,
            child: isMe
                ? Icon(Icons.person, size: 18, color: Colors.teal.shade700)
                : Text(
                    name.substring(0, 1),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade700,
                    ),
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
                    Text(
                      isMe ? 'You' : name,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isMe ? Colors.teal.shade800 : Colors.black87,
                      ),
                    ),
                    if (isMe) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.teal.shade100,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Your bid',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: Colors.teal.shade800,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    if (!isMe && bidder['rating'] != null) ...[
                      const Icon(Icons.star, size: 12, color: Colors.amber),
                      const SizedBox(width: 3),
                      Text(
                        '${bidder['rating']}',
                        style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '(${bidder['reviews']})',
                        style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                      ),
                      const SizedBox(width: 10),
                    ],
                    Icon(Icons.schedule, size: 12, color: Colors.grey.shade500),
                    const SizedBox(width: 3),
                    Text(
                      timeline,
                      style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Amount
          Text(
            '\u20B9${format(amount)}',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: isMe ? Colors.teal.shade800 : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Status chip (same pattern as other screens)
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
        bg = Colors.amber.shade50;
        fg = Colors.amber.shade800;
      case 'Shortlisted':
        bg = Colors.blue.shade50;
        fg = Colors.blue.shade700;
      case 'Accepted':
        bg = Colors.green.shade50;
        fg = Colors.green.shade700;
      case 'Rejected':
        bg = Colors.red.shade50;
        fg = Colors.red.shade700;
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
