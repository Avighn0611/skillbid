import 'package:flutter/material.dart';

class ProjectDetailsPage extends StatefulWidget {
  final Map<String, dynamic> selectedDesign;

  const ProjectDetailsPage({super.key, required this.selectedDesign});

  @override
  State<ProjectDetailsPage> createState() => _ProjectDetailsPageState();
}

class _ProjectDetailsPageState extends State<ProjectDetailsPage> {
  // ── Form controllers ──
  final _widthCtrl = TextEditingController();
  final _heightCtrl = TextEditingController();
  final _depthCtrl = TextEditingController();
  final _distFloorCtrl = TextEditingController();
  final _quantityCtrl = TextEditingController();
  final _directionsCtrl = TextEditingController();

  String? _surfaceType;
  String? _deadline;
  double _budget = 15000;

  bool _materialIncluded = false;
  bool _alreadyHasMaterials = false;
  bool _needSiteVisit = false;

  static const _surfaceOptions = ['Concrete', 'Brick', 'Wood', 'Tile'];
  static const _deadlineOptions = [
    'Within 3 days',
    'Within 1 week',
    'Within 2 weeks',
    'Flexible',
  ];

  @override
  void dispose() {
    _widthCtrl.dispose();
    _heightCtrl.dispose();
    _depthCtrl.dispose();
    _distFloorCtrl.dispose();
    _quantityCtrl.dispose();
    _directionsCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final design = widget.selectedDesign;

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
            icon: const Icon(Icons.help_outline, color: Colors.black87),
            onPressed: () {
              // TODO: help screen
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.shade200, height: 1),
        ),
      ),

      // ── Sticky bottom bar ──
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade200)),
        ),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Saved locally (placeholder)')),
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.black87,
                  side: BorderSide(color: Colors.grey.shade400),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Save Draft', style: TextStyle(fontSize: 15)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: _submitForm,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.black87,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Get Bids', style: TextStyle(fontSize: 15)),
              ),
            ),
          ],
        ),
      ),

      // ── Scrollable body ──
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── 1. Selected design card ───
            _buildDesignCard(design),
            const SizedBox(height: 20),

            // ─── 2. Upload installation area ───
            _sectionTitle('Upload installation area'),
            const SizedBox(height: 10),
            _buildUploadArea(),
            const SizedBox(height: 6),
            Text(
              'Clear lighting helps better bids',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
            ),
            const SizedBox(height: 20),
            _divider(),
            const SizedBox(height: 20),

            // ─── 3. Measurements ───
            _sectionTitle('Enter measurements'),
            const SizedBox(height: 12),
            _measurementField('Width (cm)', _widthCtrl),
            _measurementField('Height (cm)', _heightCtrl),
            _measurementField('Depth (cm)', _depthCtrl),
            _dropdownField(
              label: 'Wall / surface type',
              value: _surfaceType,
              items: _surfaceOptions,
              onChanged: (v) => setState(() => _surfaceType = v),
            ),
            _measurementField('Distance from floor (cm)', _distFloorCtrl, optional: true),
            _measurementField('Number of units / quantity', _quantityCtrl, optional: true),
            const SizedBox(height: 4),
            GestureDetector(
              onTap: () {
                // TODO: add more measurement rows
              },
              child: const Text(
                '+ Add more measurements',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.black54,
                ),
              ),
            ),
            const SizedBox(height: 20),
            _divider(),
            const SizedBox(height: 20),

            // ─── 4. Special directions ───
            _sectionTitle('Special directions'),
            const SizedBox(height: 10),
            TextField(
              controller: _directionsCtrl,
              maxLines: 4,
              decoration: InputDecoration(
                hintText:
                    'Anything specific? (e.g. finish type, color, handle style, wiring gaps, left/right alignment)',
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
            _divider(),
            const SizedBox(height: 20),

            // ─── 5. Budget slider ───
            _sectionTitle('Your budget (₹)'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: Colors.black87,
                      inactiveTrackColor: Colors.grey.shade300,
                      thumbColor: Colors.black87,
                      overlayColor: Colors.black12,
                      trackHeight: 3,
                    ),
                    child: Slider(
                      min: 1000,
                      max: 100000,
                      divisions: 99,
                      value: _budget,
                      onChanged: (v) => setState(() => _budget = v),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '₹${_budget.round().toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},')}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('₹1,000', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                Text('₹1,00,000', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
              ],
            ),
            const SizedBox(height: 20),
            _divider(),
            const SizedBox(height: 20),

            // ─── 6. Deadline ───
            _dropdownField(
              label: 'When do you want it done?',
              value: _deadline,
              items: _deadlineOptions,
              onChanged: (v) => setState(() => _deadline = v),
              isSectionHeader: true,
            ),
            const SizedBox(height: 20),
            _divider(),
            const SizedBox(height: 12),

            // ─── 7. Checkboxes ───
            _checkboxTile(
              'I want material included',
              _materialIncluded,
              (v) => setState(() => _materialIncluded = v ?? false),
            ),
            _checkboxTile(
              'I already have materials',
              _alreadyHasMaterials,
              (v) => setState(() => _alreadyHasMaterials = v ?? false),
            ),
            _checkboxTile(
              'Need site visit before final quote',
              _needSiteVisit,
              (v) => setState(() => _needSiteVisit = v ?? false),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ──────────────────────────────────────────
  // Helpers
  // ──────────────────────────────────────────

  void _submitForm() {
    if (_widthCtrl.text.isEmpty || _heightCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in at least width and height')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Bid request submitted (placeholder)')),
    );
  }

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

  // ── Design summary card ──
  Widget _buildDesignCard(Map<String, dynamic> d) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          // Image placeholder
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.image_outlined, color: Colors.grey.shade400),
          ),
          const SizedBox(width: 12),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  d['title'] as String? ?? 'Design',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  d['priceRange'] as String? ?? '',
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Colors.amber),
                    const SizedBox(width: 3),
                    Text(
                      '${d['rating'] ?? '-'}',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '(${d['reviews'] ?? 0})',
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Change button
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black87,
              side: BorderSide(color: Colors.grey.shade400),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text('Change', style: TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }

  // ── Upload area ──
  Widget _buildUploadArea() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.grey.shade50,
      ),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          // Camera box
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.camera_alt_outlined, size: 32, color: Colors.grey.shade500),
          ),
          const SizedBox(width: 14),

          // Right side
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Upload photo of the area (front view)',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _smallOutlinedButton('Take Photo', Icons.camera_alt_outlined),
                    const SizedBox(width: 8),
                    _smallOutlinedButton('Upload', Icons.upload_outlined),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallOutlinedButton(String label, IconData icon) {
    return OutlinedButton.icon(
      onPressed: () {
        // TODO: camera / gallery
      },
      icon: Icon(icon, size: 15),
      label: Text(label, style: const TextStyle(fontSize: 12)),
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.black87,
        side: BorderSide(color: Colors.grey.shade400),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }

  // ── Measurement text field ──
  Widget _measurementField(String label, TextEditingController ctrl, {bool optional = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: RichText(
              text: TextSpan(
                text: label,
                style: const TextStyle(fontSize: 13, color: Colors.black87),
                children: [
                  if (optional)
                    TextSpan(
                      text: '  (optional)',
                      style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 4,
            child: SizedBox(
              height: 40,
              child: TextField(
                controller: ctrl,
                keyboardType: TextInputType.number,
                style: const TextStyle(fontSize: 13),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Dropdown field ──
  Widget _dropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    bool isSectionHeader = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isSectionHeader) ...[
            _sectionTitle(label),
            const SizedBox(height: 10),
          ],
          Row(
            children: [
              if (!isSectionHeader) ...[
                Expanded(
                  flex: 5,
                  child: Text(
                    label,
                    style: const TextStyle(fontSize: 13, color: Colors.black87),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                flex: isSectionHeader ? 1 : 4,
                child: SizedBox(
                  height: 40,
                  child: DropdownButtonFormField<String>(
                    value: value,
                    isExpanded: true,
                    style: const TextStyle(fontSize: 13, color: Colors.black87),
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    hint: Text('Select', style: TextStyle(fontSize: 13, color: Colors.grey.shade400)),
                    items: items
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: onChanged,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Checkbox tile ──
  Widget _checkboxTile(String label, bool value, ValueChanged<bool?> onChanged) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            SizedBox(
              width: 22,
              height: 22,
              child: Checkbox(
                value: value,
                onChanged: onChanged,
                activeColor: Colors.black87,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                side: BorderSide(color: Colors.grey.shade400),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
            const SizedBox(width: 10),
            Text(label, style: const TextStyle(fontSize: 13, color: Colors.black87)),
          ],
        ),
      ),
    );
  }
}
