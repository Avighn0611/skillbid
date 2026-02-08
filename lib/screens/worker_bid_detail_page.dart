import 'package:flutter/material.dart';

class WorkerBidDetailPage extends StatefulWidget {
  final Map<String, dynamic> project;

  const WorkerBidDetailPage({super.key, required this.project});

  @override
  State<WorkerBidDetailPage> createState() => _WorkerBidDetailPageState();
}

class _WorkerBidDetailPageState extends State<WorkerBidDetailPage> {
  final _bidAmountCtrl = TextEditingController();
  final _bidNoteCtrl = TextEditingController();
  String? _bidTimeline;

  static const _timelineOptions = [
    '1–2 days',
    '3–5 days',
    '1 week',
    '2 weeks',
    '3+ weeks',
  ];

  @override
  void dispose() {
    _bidAmountCtrl.dispose();
    _bidNoteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final measurements = p['measurements'] as Map<String, dynamic>;
    final budget = p['budget'] as int;
    final images = p['imageCount'] as int;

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
          'Project Details',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_border, color: Colors.black87),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Saved to bookmarks (placeholder)')),
              );
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.shade200, height: 1),
        ),
      ),

      // ── Sticky bottom: Bid Now ──
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade200)),
        ),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: FilledButton(
          onPressed: () => _showBidSheet(context, budget),
          style: FilledButton.styleFrom(
            backgroundColor: Colors.black87,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          child: const Text('Bid Now', style: TextStyle(fontSize: 16)),
        ),
      ),

      // ── Scrollable body ──
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Project header card ───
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
                          p['title'] as String,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'Open',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${p['category']}  ·  Posted ${p['postedAgo']}',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.person_outline, size: 14, color: Colors.grey.shade500),
                      const SizedBox(width: 4),
                      Text(
                        p['clientName'] as String,
                        style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ─── Budget & Deadline ───
            Row(
              children: [
                Expanded(child: _infoBox('Budget', '₹${_formatBudget(budget)}', Icons.currency_rupee)),
                const SizedBox(width: 12),
                Expanded(child: _infoBox('Deadline', p['deadline'] as String, Icons.schedule)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _infoBox('Bids so far', '${p['bidsCount']}', Icons.gavel)),
                const SizedBox(width: 12),
                Expanded(child: _infoBox('Photos', '$images', Icons.camera_alt_outlined)),
              ],
            ),
            const SizedBox(height: 20),

            // ─── Description ───
            _sectionTitle('Description'),
            const SizedBox(height: 8),
            Text(
              p['description'] as String,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 20),
            _divider(),
            const SizedBox(height: 20),

            // ─── Photos ───
            _sectionTitle('Installation Area Photos'),
            const SizedBox(height: 10),
            if (images == 0)
              Text(
                'No photos uploaded by client',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
              )
            else
              SizedBox(
                height: 90,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: images,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (_, i) => Container(
                    width: 90,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Icon(Icons.image_outlined, color: Colors.grey.shade400),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 20),
            _divider(),
            const SizedBox(height: 20),

            // ─── Measurements ───
            _sectionTitle('Measurements'),
            const SizedBox(height: 12),
            _measurementRow('Width (cm)', measurements['width'] as String),
            _measurementRow('Height (cm)', measurements['height'] as String),
            _measurementRow('Depth (cm)', measurements['depth'] as String),
            _measurementRow('Surface type', p['surfaceType'] as String),
            const SizedBox(height: 20),
            _divider(),
            const SizedBox(height: 20),

            // ─── Special Directions ───
            _sectionTitle('Special Directions'),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Text(
                p['specialDirections'] as String,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.5,
                  color: Colors.grey.shade700,
                ),
              ),
            ),
            const SizedBox(height: 20),
            _divider(),
            const SizedBox(height: 20),

            // ─── Requirements ───
            _sectionTitle('Client Requirements'),
            const SizedBox(height: 10),
            _requirementItem(
              'Material',
              p['materialIncluded'] == true
                  ? 'Client wants material included in the bid'
                  : 'Client already has materials',
              p['materialIncluded'] == true
                  ? Icons.inventory_2_outlined
                  : Icons.check_circle_outline,
            ),
            const SizedBox(height: 8),
            _requirementItem(
              'Site Visit',
              p['siteVisit'] == true
                  ? 'Site visit required before final quote'
                  : 'No site visit needed',
              p['siteVisit'] == true
                  ? Icons.location_on_outlined
                  : Icons.location_off_outlined,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  // ──────────────────────────────────────────
  // Bid bottom sheet
  // ──────────────────────────────────────────
  void _showBidSheet(BuildContext context, int clientBudget) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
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
                'Place Your Bid',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Client budget: ₹${_formatBudget(clientBudget)}',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 20),

              // Bid amount
              const Text(
                'Your bid amount (₹)',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _bidAmountCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'e.g. ${_formatBudget(clientBudget)}',
                  hintStyle: TextStyle(color: Colors.grey.shade400),
                  prefixText: '₹ ',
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
                value: _bidTimeline,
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
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                ),
                hint: Text('Select', style: TextStyle(color: Colors.grey.shade400)),
                items: _timelineOptions
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _bidTimeline = v),
              ),
              const SizedBox(height: 16),

              // Note
              const Text(
                'Add a note (optional)',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _bidNoteCtrl,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Why should the client pick you?',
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
                    if (_bidAmountCtrl.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please enter a bid amount')),
                      );
                      return;
                    }
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Bid placed successfully (placeholder)')),
                    );
                    _bidAmountCtrl.clear();
                    _bidNoteCtrl.clear();
                    setState(() => _bidTimeline = null);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.black87,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Submit Bid', style: TextStyle(fontSize: 15)),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  // ──────────────────────────────────────────
  // Helpers
  // ──────────────────────────────────────────

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: Colors.black87,
      ),
    );
  }

  Widget _divider() => Divider(color: Colors.grey.shade200, height: 1);

  Widget _infoBox(String label, String value, IconData icon) {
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

  Widget _measurementRow(String label, String value) {
    final display = value == '-' ? 'N/A' : value;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
          Text(
            display,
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

  Widget _requirementItem(String title, String subtitle, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey.shade50,
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey.shade600),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatBudget(int amount) {
    return amount.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'),
      (m) => '${m[1]},',
    );
  }
}
