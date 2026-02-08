import 'package:flutter/material.dart';
import 'project_details_page.dart';

// ──────────────────────────────────────────────
// Dummy data – swap with backend data later
// ──────────────────────────────────────────────
final List<Map<String, dynamic>> dummyDesigns = [
  {
    'title': 'Custom Wooden Table',
    'priceRange': '₹8,000–₹18,000',
    'rating': 4.6,
    'reviews': 120,
    'estimatedTime': '5–10 days',
  },
  {
    'title': 'Wall-Mounted Shelf',
    'priceRange': '₹2,500–₹6,000',
    'rating': 4.3,
    'reviews': 87,
    'estimatedTime': '3–5 days',
  },
  {
    'title': 'Modular Cupboard',
    'priceRange': '₹15,000–₹35,000',
    'rating': 4.8,
    'reviews': 214,
    'estimatedTime': '10–18 days',
  },
  {
    'title': 'Wooden Bed Frame',
    'priceRange': '₹12,000–₹28,000',
    'rating': 4.5,
    'reviews': 156,
    'estimatedTime': '7–14 days',
  },
  {
    'title': 'Study Desk',
    'priceRange': '₹5,000–₹12,000',
    'rating': 4.4,
    'reviews': 93,
    'estimatedTime': '4–8 days',
  },
  {
    'title': 'TV Unit Console',
    'priceRange': '₹10,000–₹22,000',
    'rating': 4.7,
    'reviews': 178,
    'estimatedTime': '7–12 days',
  },
];

// ──────────────────────────────────────────────
// Sort options
// ──────────────────────────────────────────────
enum _SortMode { none, priceLow, priceHigh, rating, delivery }

class WoodworkPage extends StatefulWidget {
  const WoodworkPage({super.key});

  @override
  State<WoodworkPage> createState() => _WoodworkPageState();
}

class _WoodworkPageState extends State<WoodworkPage> {
  String _searchQuery = '';
  _SortMode _sortMode = _SortMode.none;

  List<Map<String, dynamic>> get _filteredDesigns {
    var list = dummyDesigns.where((d) {
      final title = (d['title'] as String).toLowerCase();
      return title.contains(_searchQuery.toLowerCase());
    }).toList();

    switch (_sortMode) {
      case _SortMode.priceLow:
        list.sort((a, b) => _extractMinPrice(a).compareTo(_extractMinPrice(b)));
      case _SortMode.priceHigh:
        list.sort((a, b) => _extractMinPrice(b).compareTo(_extractMinPrice(a)));
      case _SortMode.rating:
        list.sort((a, b) => (b['rating'] as double).compareTo(a['rating'] as double));
      case _SortMode.delivery:
        list.sort((a, b) => _extractMinDays(a).compareTo(_extractMinDays(b)));
      case _SortMode.none:
        break;
    }
    return list;
  }

  int _extractMinPrice(Map<String, dynamic> d) {
    final raw = (d['priceRange'] as String).replaceAll(RegExp(r'[₹,]'), '');
    return int.tryParse(raw.split('–').first.trim()) ?? 0;
  }

  int _extractMinDays(Map<String, dynamic> d) {
    final raw = (d['estimatedTime'] as String);
    return int.tryParse(raw.split('–').first.trim()) ?? 0;
  }

  void _showSortSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'Sort by',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const Divider(height: 1),
              _sortTile('Price: Low to High', _SortMode.priceLow),
              _sortTile('Price: High to Low', _SortMode.priceHigh),
              _sortTile('Rating', _SortMode.rating),
              _sortTile('Delivery Time', _SortMode.delivery),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  Widget _sortTile(String label, _SortMode mode) {
    final selected = _sortMode == mode;
    return ListTile(
      title: Text(label),
      trailing: selected ? const Icon(Icons.check, color: Colors.black87) : null,
      onTap: () {
        setState(() => _sortMode = mode);
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final designs = _filteredDesigns;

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
          'Woodwork',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.black87),
            onPressed: () {
              // TODO: open filter screen
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.shade200, height: 1),
        ),
      ),

      // ── Body ──
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: InputDecoration(
                hintText: 'Search woodwork designs (e.g. table, cupboard, shelf)',
                hintStyle: TextStyle(fontSize: 13, color: Colors.grey.shade500),
                prefixIcon: Icon(Icons.search, color: Colors.grey.shade500),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),

          // Results + Sort row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${designs.length} Results',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.black54,
                  ),
                ),
                GestureDetector(
                  onTap: _showSortSheet,
                  child: const Row(
                    children: [
                      Text(
                        'Sort',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(width: 2),
                      Icon(Icons.chevron_right, size: 18, color: Colors.black87),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Scrollable content
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              children: [
                // Upload card
                _buildUploadCard(),
                const SizedBox(height: 20),

                // Section label
                const Text(
                  'Woodwork designs',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),

                // Design cards
                if (designs.isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: Center(
                      child: Text(
                        'No designs found',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  )
                else
                  ...designs.map((d) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _DesignCard(design: d),
                      )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadCard() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          // "+" placeholder
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Icon(Icons.add, size: 28, color: Colors.grey.shade500),
          ),
          const SizedBox(width: 12),

          // Text
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Upload your own design',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Add reference photo or sketch',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),

          // Upload button
          OutlinedButton(
            onPressed: () {
              // TODO: upload flow
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black87,
              side: BorderSide(color: Colors.grey.shade400),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
            child: const Text('Upload', style: TextStyle(fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Design suggestion card
// ──────────────────────────────────────────────
class _DesignCard extends StatelessWidget {
  final Map<String, dynamic> design;
  const _DesignCard({required this.design});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => WoodworkDesignDetailsPage(design: design),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Image placeholder
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.image_outlined, color: Colors.grey.shade400),
            ),
            const SizedBox(width: 12),

            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    design['title'] as String,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    design['priceRange'] as String,
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 14, color: Colors.amber),
                      const SizedBox(width: 3),
                      Text(
                        '${design['rating']}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '(${design['reviews']})',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Estimated time: ${design['estimatedTime']}',
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),

            // Select button
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProjectDetailsPage(selectedDesign: design),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black87,
                side: BorderSide(color: Colors.grey.shade400),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              ),
              child: const Text('Select', style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Placeholder details page
// ──────────────────────────────────────────────
class WoodworkDesignDetailsPage extends StatelessWidget {
  final Map<String, dynamic> design;
  const WoodworkDesignDetailsPage({super.key, required this.design});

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
        title: Text(
          design['title'] as String,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ),
      body: Center(
        child: Text(
          'Details for "${design['title']}" coming soon',
          style: const TextStyle(color: Colors.grey),
        ),
      ),
    );
  }
}
