import 'package:flutter/material.dart';
import 'worker_bid_detail_page.dart';

// ──────────────────────────────────────────────
// Dummy open bids – swap with backend later
// These mirror the data a client fills in ProjectDetailsPage
// ──────────────────────────────────────────────
final List<Map<String, dynamic>> dummyOpenBids = [
  {
    'id': 'P001',
    'title': 'Custom Wooden Table',
    'category': 'Woodwork',
    'clientName': 'Dhruv S.',
    'postedAgo': '2 hrs ago',
    'budget': 15000,
    'deadline': 'Within 1 week',
    'bidsCount': 3,
    'description': 'Need a solid wood dining table, 6-seater, teak finish.',
    'measurements': {'width': '180', 'height': '75', 'depth': '90'},
    'surfaceType': 'Wood',
    'specialDirections': 'Matte finish preferred. Rounded edges for child safety. No glass top.',
    'materialIncluded': true,
    'siteVisit': true,
    'imageCount': 2,
  },
  {
    'id': 'P002',
    'title': 'LED Lighting Setup',
    'category': 'Electrical',
    'clientName': 'Aman K.',
    'postedAgo': '5 hrs ago',
    'budget': 9000,
    'deadline': 'Within 3 days',
    'bidsCount': 0,
    'description': 'LED strip and cove lighting for living room false ceiling.',
    'measurements': {'width': '450', 'height': '300', 'depth': '-'},
    'surfaceType': 'Concrete',
    'specialDirections': 'Warm white 3000K. Dimmable switch needed. Hide wiring inside the false ceiling.',
    'materialIncluded': true,
    'siteVisit': false,
    'imageCount': 1,
  },
  {
    'id': 'P003',
    'title': 'Full Bathroom Renovation',
    'category': 'Bathroom Remodel',
    'clientName': 'Priya M.',
    'postedAgo': '8 hrs ago',
    'budget': 75000,
    'deadline': 'Within 2 weeks',
    'bidsCount': 7,
    'description': 'Complete redo of master bathroom — tiles, fixtures, vanity, shower enclosure.',
    'measurements': {'width': '240', 'height': '300', 'depth': '180'},
    'surfaceType': 'Tile',
    'specialDirections': 'Anti-skid tiles for floor. Wall-hung WC. Rain shower with mixer. White/grey palette.',
    'materialIncluded': false,
    'siteVisit': true,
    'imageCount': 4,
  },
  {
    'id': 'P004',
    'title': 'Textured Accent Wall',
    'category': 'Wall Makeovers',
    'clientName': 'Rohit V.',
    'postedAgo': '1 day ago',
    'budget': 12000,
    'deadline': 'Within 1 week',
    'bidsCount': 2,
    'description': 'Textured paint or PVC panelling on one bedroom wall behind the bed.',
    'measurements': {'width': '360', 'height': '300', 'depth': '-'},
    'surfaceType': 'Concrete',
    'specialDirections': 'Dark charcoal or forest green. Open to panelling suggestions. Budget flexible if good quality.',
    'materialIncluded': true,
    'siteVisit': false,
    'imageCount': 1,
  },
  {
    'id': 'P005',
    'title': 'Modular Kitchen Setup',
    'category': 'Kitchen Remodel',
    'clientName': 'Neha T.',
    'postedAgo': '1 day ago',
    'budget': 120000,
    'deadline': 'Flexible',
    'bidsCount': 5,
    'description': 'L-shaped modular kitchen for new 3BHK flat. Include chimney and hob.',
    'measurements': {'width': '300', 'height': '270', 'depth': '240'},
    'surfaceType': 'Concrete',
    'specialDirections': 'Soft-close drawers. Acrylic finish in white + walnut. Tall unit for oven. Cutlery organiser in island.',
    'materialIncluded': true,
    'siteVisit': true,
    'imageCount': 3,
  },
  {
    'id': 'P006',
    'title': 'Terrace Waterproofing',
    'category': 'Waterproofing',
    'clientName': 'Suresh D.',
    'postedAgo': '2 days ago',
    'budget': 28000,
    'deadline': 'Within 2 weeks',
    'bidsCount': 4,
    'description': 'Terrace leaking in monsoon. Need chemical + membrane waterproofing.',
    'measurements': {'width': '600', 'height': '-', 'depth': '400'},
    'surfaceType': 'Concrete',
    'specialDirections': 'APP membrane preferred. Must come with minimum 5 year warranty. Fix existing cracks first.',
    'materialIncluded': true,
    'siteVisit': true,
    'imageCount': 2,
  },
  {
    'id': 'P007',
    'title': 'Full Home Painting (2BHK)',
    'category': 'Painting',
    'clientName': 'Kavitha R.',
    'postedAgo': '2 days ago',
    'budget': 22000,
    'deadline': 'Within 1 week',
    'bidsCount': 6,
    'description': '2BHK repaint — 2 bedrooms, hall, kitchen. Ceiling white, walls coloured.',
    'measurements': {'width': '-', 'height': '-', 'depth': '-'},
    'surfaceType': 'Concrete',
    'specialDirections': 'Asian Paints Royale or equivalent. Pastel shades: light green for bedroom 1, light blue for bedroom 2, beige for hall.',
    'materialIncluded': true,
    'siteVisit': false,
    'imageCount': 0,
  },
];

// ──────────────────────────────────────────────
// Worker Home Screen
// ──────────────────────────────────────────────
class WorkerHomeScreen extends StatefulWidget {
  const WorkerHomeScreen({super.key});

  @override
  State<WorkerHomeScreen> createState() => _WorkerHomeScreenState();
}

class _WorkerHomeScreenState extends State<WorkerHomeScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'All';

  static const _categories = [
    'All',
    'Woodwork',
    'Plumbing',
    'Electrical',
    'Interior Design',
    'Wall Makeovers',
    'Flooring',
    'Painting',
    'Kitchen Remodel',
    'Bathroom Remodel',
    'Waterproofing',
  ];

  List<Map<String, dynamic>> get _filtered {
    return dummyOpenBids.where((b) {
      final matchesSearch = _searchQuery.isEmpty ||
          (b['title'] as String).toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (b['category'] as String).toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (b['description'] as String).toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == 'All' ||
          b['category'] == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final bids = _filtered;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: const Text(
          'Open Projects',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.black87),
            onPressed: () {},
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
                hintText: 'Search projects by name, category...',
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

          // Category filter chips
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final cat = _categories[i];
                final selected = _selectedCategory == cat;
                return GestureDetector(
                  onTap: () => setState(() => _selectedCategory = cat),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: selected ? Colors.black87 : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected ? Colors.black87 : Colors.grey.shade300,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      cat,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: selected ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),

          // Results count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${bids.length} open project${bids.length == 1 ? '' : 's'}',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
          ),
          Divider(height: 1, color: Colors.grey.shade200),

          // Project list
          Expanded(
            child: bids.isEmpty
                ? Center(
                    child: Text(
                      'No open projects found',
                      style: TextStyle(color: Colors.grey.shade500),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    itemCount: bids.length,
                    separatorBuilder: (_, __) =>
                        Divider(height: 1, color: Colors.grey.shade200),
                    itemBuilder: (context, i) =>
                        _OpenBidTile(project: bids[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Open bid list tile
// ──────────────────────────────────────────────
class _OpenBidTile extends StatelessWidget {
  final Map<String, dynamic> project;
  const _OpenBidTile({required this.project});

  @override
  Widget build(BuildContext context) {
    final budget = project['budget'] as int;
    final bids = project['bidsCount'] as int;
    final images = project['imageCount'] as int;
    final siteVisit = project['siteVisit'] as bool;

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => WorkerBidDetailPage(project: project),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image placeholder with count
            Stack(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.image_outlined, color: Colors.grey.shade400),
                ),
                if (images > 0)
                  Positioned(
                    right: 2,
                    bottom: 2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '$images',
                        style: const TextStyle(fontSize: 9, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title + category
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          project['title'] as String,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Text(
                        project['postedAgo'] as String,
                        style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${project['category']}  ·  ${project['clientName']}',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 6),

                  // Budget + deadline
                  Row(
                    children: [
                      Icon(Icons.currency_rupee, size: 13, color: Colors.grey.shade700),
                      const SizedBox(width: 2),
                      Text(
                        _formatBudget(budget),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Icon(Icons.schedule, size: 13, color: Colors.grey.shade500),
                      const SizedBox(width: 3),
                      Text(
                        project['deadline'] as String,
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Tags row
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      _tag('$bids bid${bids == 1 ? '' : 's'}', bids == 0),
                      if (project['materialIncluded'] == true)
                        _tag('Material included', false),
                      if (siteVisit) _tag('Site visit', false),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Icon(Icons.chevron_right, color: Colors.grey.shade400),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tag(String label, bool muted) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: muted ? Colors.grey.shade100 : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: muted ? Colors.grey.shade500 : Colors.grey.shade700,
        ),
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
