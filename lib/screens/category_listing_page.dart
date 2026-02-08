import 'package:flutter/material.dart';
import 'project_details_page.dart';

// ──────────────────────────────────────────────
// Dummy data per category – swap with backend later
// ──────────────────────────────────────────────
final Map<String, List<Map<String, dynamic>>> categoryDesigns = {
  'Plumbing': [
    {'title': 'Full Bathroom Plumbing', 'priceRange': '₹10,000–₹25,000', 'rating': 4.5, 'reviews': 98, 'estimatedTime': '2–4 days'},
    {'title': 'Kitchen Sink & Drain Fix', 'priceRange': '₹2,000–₹5,000', 'rating': 4.3, 'reviews': 145, 'estimatedTime': '1–2 days'},
    {'title': 'Water Tank Installation', 'priceRange': '₹6,000–₹14,000', 'rating': 4.6, 'reviews': 73, 'estimatedTime': '1–3 days'},
    {'title': 'Pipe Leak Repair', 'priceRange': '₹1,500–₹4,000', 'rating': 4.7, 'reviews': 210, 'estimatedTime': '1 day'},
    {'title': 'Whole-House Re-piping', 'priceRange': '₹30,000–₹70,000', 'rating': 4.4, 'reviews': 56, 'estimatedTime': '5–10 days'},
    {'title': 'Geyser Installation', 'priceRange': '₹3,000–₹8,000', 'rating': 4.5, 'reviews': 132, 'estimatedTime': '1 day'},
  ],
  'Electrical': [
    {'title': 'Full Home Wiring', 'priceRange': '₹20,000–₹50,000', 'rating': 4.6, 'reviews': 112, 'estimatedTime': '4–8 days'},
    {'title': 'Switchboard Upgrade', 'priceRange': '₹2,500–₹6,000', 'rating': 4.4, 'reviews': 89, 'estimatedTime': '1–2 days'},
    {'title': 'Ceiling Fan Installation', 'priceRange': '₹800–₹2,000', 'rating': 4.7, 'reviews': 230, 'estimatedTime': '1 day'},
    {'title': 'LED Lighting Setup', 'priceRange': '₹5,000–₹15,000', 'rating': 4.5, 'reviews': 156, 'estimatedTime': '2–3 days'},
    {'title': 'Inverter & Battery Setup', 'priceRange': '₹12,000–₹30,000', 'rating': 4.3, 'reviews': 67, 'estimatedTime': '1–2 days'},
    {'title': 'Earthing & Safety Check', 'priceRange': '₹3,000–₹7,000', 'rating': 4.8, 'reviews': 45, 'estimatedTime': '1 day'},
  ],
  'Interior Design': [
    {'title': 'Living Room Makeover', 'priceRange': '₹50,000–₹1,50,000', 'rating': 4.7, 'reviews': 88, 'estimatedTime': '15–30 days'},
    {'title': 'Bedroom Interior', 'priceRange': '₹30,000–₹80,000', 'rating': 4.5, 'reviews': 134, 'estimatedTime': '10–20 days'},
    {'title': 'Space Planning Consultation', 'priceRange': '₹5,000–₹15,000', 'rating': 4.6, 'reviews': 201, 'estimatedTime': '3–5 days'},
    {'title': 'False Ceiling Design', 'priceRange': '₹15,000–₹40,000', 'rating': 4.4, 'reviews': 97, 'estimatedTime': '5–10 days'},
    {'title': 'Custom Furniture Layout', 'priceRange': '₹20,000–₹60,000', 'rating': 4.3, 'reviews': 76, 'estimatedTime': '10–15 days'},
    {'title': 'Curtain & Blind Selection', 'priceRange': '₹8,000–₹20,000', 'rating': 4.5, 'reviews': 112, 'estimatedTime': '3–7 days'},
  ],
  'Full Home Renovation': [
    {'title': 'Complete 2BHK Renovation', 'priceRange': '₹3,00,000–₹8,00,000', 'rating': 4.8, 'reviews': 65, 'estimatedTime': '45–90 days'},
    {'title': 'Complete 3BHK Renovation', 'priceRange': '₹5,00,000–₹12,00,000', 'rating': 4.7, 'reviews': 42, 'estimatedTime': '60–120 days'},
    {'title': 'Old House Restoration', 'priceRange': '₹2,00,000–₹6,00,000', 'rating': 4.6, 'reviews': 38, 'estimatedTime': '30–75 days'},
    {'title': 'Single Room Overhaul', 'priceRange': '₹80,000–₹2,00,000', 'rating': 4.5, 'reviews': 93, 'estimatedTime': '15–30 days'},
    {'title': 'Balcony & Terrace Redo', 'priceRange': '₹40,000–₹1,20,000', 'rating': 4.4, 'reviews': 71, 'estimatedTime': '10–20 days'},
  ],
  'Wall Makeovers': [
    {'title': 'Textured Accent Wall', 'priceRange': '₹8,000–₹18,000', 'rating': 4.6, 'reviews': 154, 'estimatedTime': '2–4 days'},
    {'title': 'Wallpaper Installation', 'priceRange': '₹5,000–₹15,000', 'rating': 4.4, 'reviews': 189, 'estimatedTime': '1–3 days'},
    {'title': 'Wall Panelling (PVC/WPC)', 'priceRange': '₹12,000–₹30,000', 'rating': 4.7, 'reviews': 98, 'estimatedTime': '3–6 days'},
    {'title': 'Exposed Brick Look', 'priceRange': '₹6,000–₹14,000', 'rating': 4.5, 'reviews': 76, 'estimatedTime': '2–4 days'},
    {'title': 'Mural / Wall Art', 'priceRange': '₹10,000–₹25,000', 'rating': 4.8, 'reviews': 63, 'estimatedTime': '3–7 days'},
    {'title': 'Stone Cladding', 'priceRange': '₹15,000–₹35,000', 'rating': 4.3, 'reviews': 47, 'estimatedTime': '4–8 days'},
  ],
  'Flooring': [
    {'title': 'Vitrified Tile Flooring', 'priceRange': '₹20,000–₹50,000', 'rating': 4.5, 'reviews': 178, 'estimatedTime': '5–10 days'},
    {'title': 'Wooden / Laminate Flooring', 'priceRange': '₹15,000–₹40,000', 'rating': 4.6, 'reviews': 134, 'estimatedTime': '3–7 days'},
    {'title': 'Marble Flooring', 'priceRange': '₹40,000–₹1,00,000', 'rating': 4.7, 'reviews': 89, 'estimatedTime': '7–14 days'},
    {'title': 'Epoxy Flooring', 'priceRange': '₹12,000–₹30,000', 'rating': 4.4, 'reviews': 67, 'estimatedTime': '3–5 days'},
    {'title': 'Vinyl Floor Installation', 'priceRange': '₹8,000–₹20,000', 'rating': 4.3, 'reviews': 102, 'estimatedTime': '2–4 days'},
    {'title': 'Outdoor Deck / Patio', 'priceRange': '₹25,000–₹60,000', 'rating': 4.5, 'reviews': 54, 'estimatedTime': '5–10 days'},
  ],
  'Painting': [
    {'title': 'Full Home Painting (2BHK)', 'priceRange': '₹15,000–₹35,000', 'rating': 4.5, 'reviews': 245, 'estimatedTime': '3–6 days'},
    {'title': 'Single Room Repaint', 'priceRange': '₹3,000–₹8,000', 'rating': 4.4, 'reviews': 312, 'estimatedTime': '1–2 days'},
    {'title': 'Exterior Painting', 'priceRange': '₹25,000–₹60,000', 'rating': 4.6, 'reviews': 98, 'estimatedTime': '5–12 days'},
    {'title': 'Waterproof Paint Coating', 'priceRange': '₹8,000–₹20,000', 'rating': 4.3, 'reviews': 156, 'estimatedTime': '2–4 days'},
    {'title': 'Stencil / Pattern Painting', 'priceRange': '₹5,000–₹15,000', 'rating': 4.7, 'reviews': 87, 'estimatedTime': '2–5 days'},
    {'title': 'Wood Polish & Lacquer', 'priceRange': '₹4,000–₹12,000', 'rating': 4.5, 'reviews': 73, 'estimatedTime': '2–3 days'},
  ],
  'Kitchen Remodel': [
    {'title': 'Modular Kitchen Setup', 'priceRange': '₹60,000–₹2,00,000', 'rating': 4.7, 'reviews': 167, 'estimatedTime': '15–30 days'},
    {'title': 'Kitchen Countertop Replace', 'priceRange': '₹15,000–₹40,000', 'rating': 4.5, 'reviews': 98, 'estimatedTime': '3–7 days'},
    {'title': 'Chimney & Hob Install', 'priceRange': '₹8,000–₹20,000', 'rating': 4.6, 'reviews': 213, 'estimatedTime': '1–2 days'},
    {'title': 'Cabinet Refacing', 'priceRange': '₹20,000–₹50,000', 'rating': 4.4, 'reviews': 76, 'estimatedTime': '5–10 days'},
    {'title': 'Kitchen Tile Backsplash', 'priceRange': '₹5,000–₹15,000', 'rating': 4.3, 'reviews': 134, 'estimatedTime': '2–4 days'},
    {'title': 'Pantry & Storage Build', 'priceRange': '₹12,000–₹30,000', 'rating': 4.5, 'reviews': 65, 'estimatedTime': '4–8 days'},
  ],
  'Bathroom Remodel': [
    {'title': 'Full Bathroom Renovation', 'priceRange': '₹40,000–₹1,20,000', 'rating': 4.6, 'reviews': 143, 'estimatedTime': '10–20 days'},
    {'title': 'Shower Enclosure Install', 'priceRange': '₹10,000–₹25,000', 'rating': 4.5, 'reviews': 112, 'estimatedTime': '2–4 days'},
    {'title': 'Vanity & Basin Setup', 'priceRange': '₹8,000–₹22,000', 'rating': 4.4, 'reviews': 87, 'estimatedTime': '2–3 days'},
    {'title': 'Bathroom Tile Work', 'priceRange': '₹12,000–₹30,000', 'rating': 4.7, 'reviews': 178, 'estimatedTime': '4–8 days'},
    {'title': 'Jacuzzi / Bathtub Install', 'priceRange': '₹25,000–₹70,000', 'rating': 4.3, 'reviews': 34, 'estimatedTime': '3–6 days'},
    {'title': 'Water-Saving Fixtures', 'priceRange': '₹5,000–₹15,000', 'rating': 4.5, 'reviews': 156, 'estimatedTime': '1–2 days'},
  ],
  'Waterproofing': [
    {'title': 'Terrace Waterproofing', 'priceRange': '₹15,000–₹40,000', 'rating': 4.6, 'reviews': 132, 'estimatedTime': '3–6 days'},
    {'title': 'Bathroom Waterproofing', 'priceRange': '₹8,000–₹18,000', 'rating': 4.7, 'reviews': 198, 'estimatedTime': '2–4 days'},
    {'title': 'Basement Seepage Fix', 'priceRange': '₹20,000–₹50,000', 'rating': 4.4, 'reviews': 67, 'estimatedTime': '4–8 days'},
    {'title': 'External Wall Treatment', 'priceRange': '₹12,000–₹30,000', 'rating': 4.5, 'reviews': 89, 'estimatedTime': '3–5 days'},
    {'title': 'Tank Waterproofing', 'priceRange': '₹10,000–₹25,000', 'rating': 4.3, 'reviews': 54, 'estimatedTime': '2–4 days'},
    {'title': 'Crack Injection & Sealing', 'priceRange': '₹5,000–₹12,000', 'rating': 4.6, 'reviews': 145, 'estimatedTime': '1–3 days'},
  ],
};

// ──────────────────────────────────────────────
// Search hint per category
// ──────────────────────────────────────────────
final Map<String, String> _searchHints = {
  'Plumbing': 'Search plumbing services (e.g. leak, pipe, geyser)',
  'Electrical': 'Search electrical work (e.g. wiring, fan, lights)',
  'Interior Design': 'Search interior designs (e.g. living room, bedroom)',
  'Full Home Renovation': 'Search renovation services (e.g. 2BHK, restoration)',
  'Wall Makeovers': 'Search wall designs (e.g. wallpaper, panelling)',
  'Flooring': 'Search flooring types (e.g. marble, laminate, tile)',
  'Painting': 'Search painting services (e.g. exterior, stencil)',
  'Kitchen Remodel': 'Search kitchen work (e.g. modular, countertop)',
  'Bathroom Remodel': 'Search bathroom work (e.g. shower, vanity, tiles)',
  'Waterproofing': 'Search waterproofing (e.g. terrace, basement, seepage)',
};

// ──────────────────────────────────────────────
// Upload card subtitle per category
// ──────────────────────────────────────────────
final Map<String, String> _uploadSubtitles = {
  'Plumbing': 'Add a photo of the issue or area',
  'Electrical': 'Add a photo of the setup or issue',
  'Interior Design': 'Add reference photo or mood board',
  'Full Home Renovation': 'Add floor plan or reference photos',
  'Wall Makeovers': 'Add reference photo or inspiration',
  'Flooring': 'Add a photo of the area or material sample',
  'Painting': 'Add reference photo or colour swatch',
  'Kitchen Remodel': 'Add reference photo or layout sketch',
  'Bathroom Remodel': 'Add reference photo or layout sketch',
  'Waterproofing': 'Add a photo of the problem area',
};

// ──────────────────────────────────────────────
// Sort options
// ──────────────────────────────────────────────
enum _SortMode { none, priceLow, priceHigh, rating, delivery }

// ──────────────────────────────────────────────
// Generic category listing page
// ──────────────────────────────────────────────
class CategoryListingPage extends StatefulWidget {
  final String categoryName;

  const CategoryListingPage({super.key, required this.categoryName});

  @override
  State<CategoryListingPage> createState() => _CategoryListingPageState();
}

class _CategoryListingPageState extends State<CategoryListingPage> {
  String _searchQuery = '';
  _SortMode _sortMode = _SortMode.none;

  List<Map<String, dynamic>> get _allDesigns =>
      categoryDesigns[widget.categoryName] ?? [];

  List<Map<String, dynamic>> get _filteredDesigns {
    var list = _allDesigns.where((d) {
      final title = (d['title'] as String).toLowerCase();
      return title.contains(_searchQuery.toLowerCase());
    }).toList();

    switch (_sortMode) {
      case _SortMode.priceLow:
        list.sort((a, b) => _extractMinPrice(a).compareTo(_extractMinPrice(b)));
      case _SortMode.priceHigh:
        list.sort((a, b) => _extractMinPrice(b).compareTo(_extractMinPrice(a)));
      case _SortMode.rating:
        list.sort((a, b) =>
            (b['rating'] as double).compareTo(a['rating'] as double));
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
    final name = widget.categoryName;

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
          name,
          style: const TextStyle(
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
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: InputDecoration(
                hintText: _searchHints[name] ?? 'Search $name services',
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
                _buildUploadCard(name),
                const SizedBox(height: 20),

                // Section label
                Text(
                  '$name designs',
                  style: const TextStyle(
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
                        child: _DesignCard(
                          design: d,
                          categoryName: name,
                        ),
                      )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadCard(String name) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Upload your own design',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _uploadSubtitles[name] ?? 'Add reference photo or sketch',
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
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
// Design card
// ──────────────────────────────────────────────
class _DesignCard extends StatelessWidget {
  final Map<String, dynamic> design;
  final String categoryName;

  const _DesignCard({required this.design, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CategoryDesignDetailsPage(
              design: design,
              categoryName: categoryName,
            ),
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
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
class CategoryDesignDetailsPage extends StatelessWidget {
  final Map<String, dynamic> design;
  final String categoryName;

  const CategoryDesignDetailsPage({
    super.key,
    required this.design,
    required this.categoryName,
  });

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
