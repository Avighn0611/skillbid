import 'package:flutter/material.dart';
import '../theme.dart';
import 'woodwork_page.dart';
import 'category_listing_page.dart';

class ClientHomeScreen extends StatefulWidget {
  const ClientHomeScreen({super.key});

  @override
  State<ClientHomeScreen> createState() => _ClientHomeScreenState();
}

class _ClientHomeScreenState extends State<ClientHomeScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.85);
  int _currentPage = 0;

  static const List<_Category> _categories = [
    _Category(Icons.carpenter, 'Woodwork', Color(0xFFFEF3C7), Color(0xFFD97706)),
    _Category(Icons.plumbing, 'Plumbing', Color(0xFFDBEAFE), Color(0xFF2563EB)),
    _Category(Icons.electrical_services, 'Electrical', Color(0xFFFEE2E2), Color(0xFFDC2626)),
    _Category(Icons.design_services, 'Interior Design', Color(0xFFF3E8FF), Color(0xFF9333EA)),
    _Category(Icons.home_repair_service, 'Full Home\nRenovation', Color(0xFFE0F2FE), Color(0xFF0284C7)),
    _Category(Icons.format_paint, 'Wall Makeovers', Color(0xFFFCE7F3), Color(0xFFDB2777)),
    _Category(Icons.layers, 'Flooring', Color(0xFFD1FAE5), Color(0xFF059669)),
    _Category(Icons.brush, 'Painting', Color(0xFFFFF7ED), Color(0xFFEA580C)),
    _Category(Icons.kitchen, 'Kitchen Remodel', Color(0xFFF0FDFA), Color(0xFF0D9488)),
    _Category(Icons.bathtub, 'Bathroom Remodel', Color(0xFFEDE9FE), Color(0xFF7C3AED)),
    _Category(Icons.water_drop, 'Waterproofing', Color(0xFFE0F2FE), Color(0xFF0369A1)),
  ];

  static const List<_RecommendedItem> _recommended = [
    _RecommendedItem('Modern Wall Makeover', '₹8k–₹15k', Color(0xFFFCE7F3), Icons.format_paint),
    _RecommendedItem('Kitchen Refresh', '₹25k–₹60k', Color(0xFFF0FDFA), Icons.kitchen),
    _RecommendedItem('Flooring Upgrade', '₹12k–₹30k', Color(0xFFD1FAE5), Icons.layers),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: CustomScrollView(
        slivers: [
          // App bar
          SliverAppBar(
            floating: true,
            snap: true,
            expandedHeight: 64,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
              title: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF0D9488), Color(0xFF14B8A6)],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.handshake, size: 16, color: Colors.white),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'SkillBid',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: context.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                  color: context.subtle,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.notifications_outlined,
                      color: context.onSurface, size: 20),
                  constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                  padding: EdgeInsets.zero,
                ),
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search Bar
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                  child: Container(
                    decoration: BoxDecoration(
                      color: context.surface,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: context.shadow,
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search projects or services...',
                        hintStyle: TextStyle(
                          color: context.tertiary,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        prefixIcon: Icon(Icons.search_rounded,
                            color: context.tertiary, size: 22),
                        filled: true,
                        fillColor: context.surface,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ),

                // Section header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                  child: Text(
                    'What do you need?',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3,
                      color: context.onSurface,
                    ),
                  ),
                ),

                // Category grid
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _categories.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.95,
                    ),
                    itemBuilder: (context, index) {
                      final cat = _categories[index];
                      return _CategoryTile(cat: cat, onTap: () {
                        final name = cat.label.replaceAll('\n', ' ');
                        if (name == 'Woodwork') {
                          Navigator.push(context,
                            MaterialPageRoute(builder: (_) => const WoodworkPage()));
                        } else {
                          Navigator.push(context,
                            MaterialPageRoute(
                              builder: (_) => CategoryListingPage(categoryName: name)));
                        }
                      });
                    },
                  ),
                ),
                const SizedBox(height: 28),

                // Recommended section
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recommended for you',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                          color: context.onSurface,
                        ),
                      ),
                      Text(
                        'See all',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: context.teal,
                        ),
                      ),
                    ],
                  ),
                ),

                // Recommended carousel
                SizedBox(
                  height: 200,
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (i) => setState(() => _currentPage = i),
                    itemCount: _recommended.length,
                    itemBuilder: (context, index) {
                      final item = _recommended[index];
                      return _RecommendedCard(item: item);
                    },
                  ),
                ),
                const SizedBox(height: 14),

                // Page dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _recommended.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      height: 6,
                      width: _currentPage == index ? 24 : 6,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? context.teal
                            : context.tertiary,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Category Tile ──
class _CategoryTile extends StatelessWidget {
  final _Category cat;
  final VoidCallback onTap;

  const _CategoryTile({required this.cat, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final chipBg = context.isDark
        ? cat.bgColor.withAlpha(40)
        : cat.bgColor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: context.surface,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: context.shadow,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: chipBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(cat.icon, size: 22, color: cat.iconColor),
            ),
            const SizedBox(height: 8),
            Text(
              cat.label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: context.onSurface,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Recommended Card ──
class _RecommendedCard extends StatelessWidget {
  final _RecommendedItem item;

  const _RecommendedCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Container(
        decoration: BoxDecoration(
          color: context.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: context.shadow,
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gradient image placeholder
            Container(
              height: 100,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    item.accentColor,
                    item.accentColor.withAlpha(100),
                  ],
                ),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              child: Center(
                child: Icon(item.icon, size: 40, color: Colors.white.withAlpha(200)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: context.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.price,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: context.secondary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 34,
                          decoration: BoxDecoration(
                            color: context.teal.withAlpha(15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              'View Details',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: context.teal,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Category {
  final IconData icon;
  final String label;
  final Color bgColor;
  final Color iconColor;
  const _Category(this.icon, this.label, this.bgColor, this.iconColor);
}

class _RecommendedItem {
  final String title;
  final String price;
  final Color accentColor;
  final IconData icon;
  const _RecommendedItem(this.title, this.price, this.accentColor, this.icon);
}
