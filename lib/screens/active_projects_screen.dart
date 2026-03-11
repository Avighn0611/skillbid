import 'package:flutter/material.dart';
import '../theme.dart';
import 'chat_screen.dart' show dummyConversations;
import 'chat_detail_screen.dart' show dummyMessages;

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

// Category color map
const _categoryColors = {
  'Woodwork': (Color(0xFFFEF3C7), Color(0xFFD97706)),
  'Plumbing': (Color(0xFFDBEAFE), Color(0xFF2563EB)),
  'Electrical': (Color(0xFFFEE2E2), Color(0xFFDC2626)),
  'Interior Design': (Color(0xFFF3E8FF), Color(0xFF9333EA)),
  'Kitchen Remodel': (Color(0xFFF0FDFA), Color(0xFF0D9488)),
  'Painting': (Color(0xFFFFF7ED), Color(0xFFEA580C)),
  'Waterproofing': (Color(0xFFE0F2FE), Color(0xFF0369A1)),
};

(Color, Color) _colorsFor(String category) {
  return _categoryColors[category] ?? (const Color(0xFFF3F4F6), const Color(0xFF6B7280));
}

// Category icon map
const _categoryIcons = {
  'Woodwork': Icons.carpenter,
  'Plumbing': Icons.plumbing,
  'Electrical': Icons.electrical_services,
  'Interior Design': Icons.design_services,
  'Kitchen Remodel': Icons.kitchen,
  'Painting': Icons.brush,
  'Waterproofing': Icons.water_drop,
};

IconData _iconFor(String category) {
  return _categoryIcons[category] ?? Icons.assignment_outlined;
}

// ──────────────────────────────────────────────
// Up for Bid Screen
// ──────────────────────────────────────────────
class UpForBidScreen extends StatelessWidget {
  const UpForBidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: AppBar(
        backgroundColor: context.surface,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        title: Row(
          children: [
            Text(
              'Up for Bid',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
                color: context.onSurface,
              ),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: context.teal.withAlpha(20),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${dummyUpForBid.length}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: context.teal,
                ),
              ),
            ),
          ],
        ),
      ),
      body: dummyUpForBid.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.assignment_outlined,
                      size: 56, color: context.border),
                  const SizedBox(height: 12),
                  Text('No projects up for bid yet',
                      style: TextStyle(color: context.tertiary)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              itemCount: dummyUpForBid.length,
              itemBuilder: (context, i) =>
                  _UpForBidCard(project: dummyUpForBid[i]),
            ),
    );
  }
}

// ──────────────────────────────────────────────
// Bidded Projects Screen
// ──────────────────────────────────────────────
class BiddedProjectsScreen extends StatelessWidget {
  const BiddedProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: AppBar(
        backgroundColor: context.surface,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        title: Row(
          children: [
            Text(
              'Bidded Projects',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
                color: context.onSurface,
              ),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: context.teal.withAlpha(20),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${dummyBidded.length}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: context.teal,
                ),
              ),
            ),
          ],
        ),
      ),
      body: dummyBidded.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.handshake_outlined,
                      size: 56, color: context.border),
                  const SizedBox(height: 12),
                  Text('No bidded projects yet',
                      style: TextStyle(color: context.tertiary)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              itemCount: dummyBidded.length,
              itemBuilder: (context, i) =>
                  _BiddedCard(project: dummyBidded[i]),
            ),
    );
  }
}

// ──────────────────────────────────────────────
// Up for Bid Card
// ──────────────────────────────────────────────
class _UpForBidCard extends StatelessWidget {
  final Map<String, dynamic> project;
  const _UpForBidCard({required this.project});

  @override
  Widget build(BuildContext context) {
    final bids = project['bidsReceived'] as int;
    final category = project['category'] as String;
    final (baseBgColor, fgColor) = _colorsFor(category);
    final bgColor = context.isDark ? baseBgColor.withAlpha(40) : baseBgColor;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: context.surface,
        borderRadius: BorderRadius.circular(14),
        elevation: 0,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    _ProjectStatusPage(project: project, isBidded: false),
              ),
            );
          },
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: context.border),
            ),
            child: Row(
              children: [
                // Category icon with color
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(_iconFor(category), size: 22, color: fgColor),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        project['title'] as String,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: context.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${project['category']}  ·  ${project['budget']}',
                        style: TextStyle(
                            fontSize: 12, color: context.secondary),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: bids > 0
                                  ? context.teal.withAlpha(15)
                                  : context.subtle,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '$bids bid${bids == 1 ? '' : 's'}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: bids > 0
                                    ? context.teal
                                    : context.secondary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(Icons.schedule,
                              size: 12, color: context.tertiary),
                          const SizedBox(width: 3),
                          Text(
                            project['postedAgo'] as String,
                            style: TextStyle(
                                fontSize: 11, color: context.tertiary),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right,
                    color: context.border, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Bidded Card
// ──────────────────────────────────────────────
class _BiddedCard extends StatelessWidget {
  final Map<String, dynamic> project;
  const _BiddedCard({required this.project});

  @override
  Widget build(BuildContext context) {
    final status = project['status'] as String;
    final category = project['category'] as String;
    final (baseBgColor, fgColor) = _colorsFor(category);
    final bgColor = context.isDark ? baseBgColor.withAlpha(40) : baseBgColor;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: context.surface,
        borderRadius: BorderRadius.circular(14),
        elevation: 0,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    _ProjectStatusPage(project: project, isBidded: true),
              ),
            );
          },
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: context.border),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    status == 'Completed'
                        ? Icons.check_circle_outline
                        : _iconFor(category),
                    size: 22,
                    color: fgColor,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        project['title'] as String,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: context.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${project['contractor']}  ·  ${project['bidAmount']}',
                        style: TextStyle(
                            fontSize: 12, color: context.secondary),
                      ),
                      const SizedBox(height: 6),
                      _StatusChip(status: status),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right,
                    color: context.border, size: 20),
              ],
            ),
          ),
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
    final IconData icon;
    switch (status) {
      case 'In Progress':
        bg = context.isDark ? const Color(0xFFFEF3C7).withAlpha(40) : const Color(0xFFFEF3C7);
        fg = const Color(0xFFD97706);
        icon = Icons.autorenew;
      case 'Contractor Assigned':
        bg = context.isDark ? const Color(0xFFDBEAFE).withAlpha(40) : const Color(0xFFDBEAFE);
        fg = const Color(0xFF2563EB);
        icon = Icons.person_pin;
      case 'Completed':
        bg = context.isDark ? const Color(0xFFD1FAE5).withAlpha(40) : const Color(0xFFD1FAE5);
        fg = const Color(0xFF059669);
        icon = Icons.check_circle;
      default:
        bg = context.subtle;
        fg = context.secondary;
        icon = Icons.info_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: fg),
          const SizedBox(width: 4),
          Text(
            status,
            style: TextStyle(
                fontSize: 11, fontWeight: FontWeight.w600, color: fg),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Project Status Detail Page
// ──────────────────────────────────────────────
class _ProjectStatusPage extends StatefulWidget {
  final Map<String, dynamic> project;
  final bool isBidded;

  const _ProjectStatusPage({required this.project, required this.isBidded});

  @override
  State<_ProjectStatusPage> createState() => _ProjectStatusPageState();
}

class _ProjectStatusPageState extends State<_ProjectStatusPage> {
  bool _showChat = false;
  final _msgCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  late List<Map<String, dynamic>> _messages;

  @override
  void initState() {
    super.initState();
    if (widget.isBidded) {
      final contractor = widget.project['contractor'] as String;
      final conversation =
          dummyConversations.cast<Map<String, dynamic>>().firstWhere(
                (c) => c['name'] == contractor,
                orElse: () => <String, dynamic>{'id': '0'},
              );
      final id = conversation['id'] as String;
      _messages = List.from(dummyMessages[id] ?? []);
    } else {
      _messages = [];
    }
  }

  @override
  void dispose() {
    _msgCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _msgCtrl.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add({'text': text, 'isMe': true, 'time': 'Now'});
    });
    _msgCtrl.clear();

    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final category = widget.project['category'] as String;
    final (_, accentColor) = _colorsFor(category);

    return Scaffold(
      backgroundColor: context.bg,
      appBar: AppBar(
        backgroundColor: context.surface,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: context.subtle,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.arrow_back, color: context.onSurface, size: 18),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          widget.isBidded
              ? (widget.project['title'] as String)
              : 'Project Status',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: context.onSurface,
          ),
        ),
      ),
      body: Column(
        children: [
          if (widget.isBidded) _buildSegmentedToggle(accentColor),
          Expanded(
            child: _showChat && widget.isBidded
                ? _buildChatView()
                : _buildStatusView(),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentedToggle(Color accent) {
    return Container(
      color: context.surface,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Container(
        height: 44,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: context.subtle,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            _toggleTab('Chat', Icons.chat_bubble_outline, _showChat, () {
              setState(() => _showChat = true);
            }),
            _toggleTab('Status', Icons.timeline, !_showChat, () {
              setState(() => _showChat = false);
            }),
          ],
        ),
      ),
    );
  }

  Widget _toggleTab(
      String label, IconData icon, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? context.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: context.shadow,
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16,
                color: active
                    ? context.teal
                    : context.tertiary,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: active
                      ? context.onSurface
                      : context.tertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Chat View ──
  Widget _buildChatView() {
    final contractor = widget.project['contractor'] as String;

    return Column(
      children: [
        // Contractor header
        Container(
          color: context.surface,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF0D9488),
                      const Color(0xFF14B8A6).withAlpha(180),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    contractor.substring(0, 1),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contractor,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: context.onSurface,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      widget.project['category'] as String,
                      style: TextStyle(
                          fontSize: 11, color: context.tertiary),
                    ),
                  ],
                ),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: context.subtle,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.call_outlined,
                    color: context.onSurface, size: 18),
              ),
            ],
          ),
        ),

        // Messages
        Expanded(
          child: Container(
            color: context.bg,
            child: _messages.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: context.subtle,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(Icons.chat_bubble_outline,
                              size: 28, color: context.border),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'No messages yet',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: context.secondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Start a conversation with $contractor',
                          style: TextStyle(
                              fontSize: 12, color: context.tertiary),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    controller: _scrollCtrl,
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final msg = _messages[index];
                      final isMe = msg['isMe'] as bool;
                      final showTime = index == 0 ||
                          _messages[index - 1]['time'] != msg['time'];

                      return Column(
                        children: [
                          if (showTime)
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 10),
                              child: Text(
                                msg['time'] as String,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: context.tertiary,
                                ),
                              ),
                            ),
                          _ChatBubble(
                              text: msg['text'] as String, isMe: isMe),
                        ],
                      );
                    },
                  ),
          ),
        ),

        // Input bar
        Container(
          decoration: BoxDecoration(
            color: context.surface,
            boxShadow: [
              BoxShadow(
                color: context.shadow,
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          padding: EdgeInsets.fromLTRB(
            12,
            10,
            8,
            10 + MediaQuery.of(context).padding.bottom,
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: context.subtle,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.attach_file,
                    color: context.secondary, size: 18),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: context.subtle,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: context.border),
                  ),
                  child: TextField(
                    controller: _msgCtrl,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendMessage(),
                    style: TextStyle(fontSize: 14, color: context.onSurface),
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      hintStyle: TextStyle(
                        fontSize: 14,
                        color: context.tertiary,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0D9488), Color(0xFF14B8A6)],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: IconButton(
                  icon: const Icon(Icons.send, color: Colors.white, size: 16),
                  onPressed: _sendMessage,
                  constraints: const BoxConstraints(),
                  padding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Status View ──
  Widget _buildStatusView() {
    final category = widget.project['category'] as String;
    final (baseBgColor, fgColor) = _colorsFor(category);
    final bgColor = context.isDark ? baseBgColor.withAlpha(40) : baseBgColor;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Project header card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: context.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: context.shadow,
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(_iconFor(category), size: 24, color: fgColor),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.project['title'] as String,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: context.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        category,
                        style: TextStyle(
                            fontSize: 13, color: context.secondary),
                      ),
                      if (widget.isBidded) ...[
                        const SizedBox(height: 8),
                        _StatusChip(
                            status: widget.project['status'] as String),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Details card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: context.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: context.shadow,
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Details',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: context.onSurface,
                  ),
                ),
                const SizedBox(height: 12),
                _detailRow('Budget', widget.project['budget'] as String),
                if (widget.isBidded) ...[
                  _detailRow(
                      'Accepted Bid', widget.project['bidAmount'] as String),
                  _detailRow(
                      'Contractor', widget.project['contractor'] as String),
                  _detailRow(
                      'Started on', widget.project['startedOn'] as String),
                ] else ...[
                  _detailRow(
                      'Bids Received', '${widget.project['bidsReceived']}'),
                  _detailRow('Posted', widget.project['postedAgo'] as String),
                  _detailRow(
                      'Deadline', widget.project['deadline'] as String),
                ],
              ],
            ),
          ),

          if (!widget.isBidded &&
              (widget.project['bidsReceived'] as int) > 0) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: context.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: context.shadow,
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Bids',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: context.onSurface,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                          color: context.teal.withAlpha(15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${widget.project['bidsReceived']}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: context.teal,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(
                    widget.project['bidsReceived'] as int,
                    (i) => _bidCard(i),
                  ),
                ],
              ),
            ),
          ],

          if (widget.isBidded) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: context.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: context.shadow,
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Timeline',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: context.onSurface,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _timelineStep('Project posted', true, false),
                  _timelineStep('Bids received', true, false),
                  _timelineStep('Contractor assigned', true, false),
                  _timelineStep(
                    'Work in progress',
                    widget.project['status'] == 'In Progress' ||
                        widget.project['status'] == 'Completed',
                    widget.project['status'] == 'In Progress',
                  ),
                  _timelineStep(
                    'Completed',
                    widget.project['status'] == 'Completed',
                    widget.project['status'] == 'Completed',
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
        ],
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
            style: TextStyle(fontSize: 13, color: context.secondary),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: context.onSurface,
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
    final ratings = [4.8, 4.5, 4.2, 4.6, 4.3];

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.subtle,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: context.border,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                names[index % names.length].substring(0, 1),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: context.onSurface,
                ),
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
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: context.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        size: 13, color: Color(0xFFF59E0B)),
                    const SizedBox(width: 3),
                    Text(
                      '${ratings[index % ratings.length]}',
                      style: TextStyle(
                          fontSize: 11, color: context.secondary),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            amounts[index % amounts.length],
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: context.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _timelineStep(String label, bool done, bool isCurrent) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done
                    ? context.teal
                    : context.border,
                boxShadow: isCurrent
                    ? [
                        BoxShadow(
                          color: context.teal.withAlpha(40),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ]
                    : null,
              ),
              child: done
                  ? const Icon(Icons.check, size: 13, color: Colors.white)
                  : null,
            ),
            if (label != 'Completed')
              Container(
                width: 2,
                height: 28,
                margin: const EdgeInsets.symmetric(vertical: 2),
                decoration: BoxDecoration(
                  color: done
                      ? context.teal
                      : context.border,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
          ],
        ),
        const SizedBox(width: 14),
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: done ? FontWeight.w600 : FontWeight.w400,
              color: done
                  ? context.onSurface
                  : context.tertiary,
            ),
          ),
        ),
      ],
    );
  }
}

// ──────────────────────────────────────────────
// Chat bubble
// ──────────────────────────────────────────────
class _ChatBubble extends StatelessWidget {
  final String text;
  final bool isMe;

  const _ChatBubble({required this.text, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.72,
        ),
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isMe ? context.onSurface : context.surface,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(isMe ? 18 : 4),
            bottomRight: Radius.circular(isMe ? 4 : 18),
          ),
          boxShadow: [
            BoxShadow(
              color: context.shadow,
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            color: isMe ? context.bg : context.onSurface,
            height: 1.35,
          ),
        ),
      ),
    );
  }
}
