import 'package:flutter/material.dart';
import '../theme.dart';

// Dummy reviews — swap with backend later
// Backend fields expected: customerName, rating (1-5), comment, date, projectTitle
final List<Map<String, dynamic>> _dummyReviews = [
  {
    'customerName': 'Suresh D.',
    'rating': 5,
    'comment': 'Excellent work on the terrace waterproofing. Very professional, completed on time and the coating quality is top notch. Would definitely hire again.',
    'date': '28 Feb 2026',
    'projectTitle': 'Terrace Waterproofing',
  },
  {
    'customerName': 'Neha T.',
    'rating': 4,
    'comment': 'Good work overall on the kitchen tiling. Minor delay in starting but the final result was clean and neat. Communication was smooth throughout.',
    'date': '14 Feb 2026',
    'projectTitle': 'Kitchen Tile Fixing',
  },
  {
    'customerName': 'Ramesh K.',
    'rating': 5,
    'comment': 'Really satisfied with the plastering job. The finish is very smooth and he cleaned up the site before leaving. Highly recommended.',
    'date': '2 Jan 2026',
    'projectTitle': 'Wall Plastering (2BHK)',
  },
  {
    'customerName': 'Anita P.',
    'rating': 4,
    'comment': 'Bathroom waterproofing was done well. No leaks so far after 3 weeks. A bit slow on Day 1 but made up for it later.',
    'date': '10 Dec 2025',
    'projectTitle': 'Bathroom Waterproofing',
  },
  {
    'customerName': 'Vikram S.',
    'rating': 5,
    'comment': 'Very skilled and honest. Completed the civil repair work faster than expected and also pointed out a small crack we had missed. Great attention to detail.',
    'date': '18 Nov 2025',
    'projectTitle': 'Civil Repair Work',
  },
  {
    'customerName': 'Priya M.',
    'rating': 3,
    'comment': 'Work was decent but the site was left a bit messy at the end of day 2. Had to remind for cleanup. The end result is fine though.',
    'date': '30 Oct 2025',
    'projectTitle': 'External Wall Coating',
  },
];

class WorkerReviewsScreen extends StatelessWidget {
  const WorkerReviewsScreen({super.key});

  double get _averageRating {
    if (_dummyReviews.isEmpty) return 0;
    final total = _dummyReviews.fold<int>(0, (sum, r) => sum + (r['rating'] as int));
    return total / _dummyReviews.length;
  }

  @override
  Widget build(BuildContext context) {
    final avg = _averageRating;
    final ratingCounts = List.generate(5, (i) {
      final star = 5 - i;
      return _dummyReviews.where((r) => r['rating'] == star).length;
    });

    return Scaffold(
      backgroundColor: context.bg,
      appBar: AppBar(
        backgroundColor: context.surface,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          'My Reviews',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: context.onSurface,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: context.border, height: 1),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── Rating summary card ──
          Container(
            padding: const EdgeInsets.all(20),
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
                // Big rating number
                Column(
                  children: [
                    Text(
                      avg.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        color: context.onSurface,
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: List.generate(
                        5,
                        (i) => Icon(
                          i < avg.floor()
                              ? Icons.star
                              : (i < avg && avg - avg.floor() >= 0.5)
                                  ? Icons.star_half
                                  : Icons.star_border,
                          size: 16,
                          color: Colors.amber.shade600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_dummyReviews.length} reviews',
                      style: TextStyle(fontSize: 11, color: context.secondary),
                    ),
                  ],
                ),
                const SizedBox(width: 24),

                // Bar breakdown
                Expanded(
                  child: Column(
                    children: List.generate(5, (i) {
                      final star = 5 - i;
                      final count = ratingCounts[i];
                      final ratio = _dummyReviews.isEmpty ? 0.0 : count / _dummyReviews.length;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          children: [
                            Text(
                              '$star',
                              style: TextStyle(fontSize: 11, color: context.secondary),
                            ),
                            const SizedBox(width: 4),
                            Icon(Icons.star, size: 11, color: Colors.amber.shade500),
                            const SizedBox(width: 6),
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: ratio,
                                  minHeight: 6,
                                  backgroundColor: context.border,
                                  color: Colors.amber.shade500,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '$count',
                              style: TextStyle(fontSize: 11, color: context.secondary),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ── Review list ──
          ..._dummyReviews.map((r) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ReviewCard(review: r),
              )),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final Map<String, dynamic> review;
  const _ReviewCard({required this.review});

  @override
  Widget build(BuildContext context) {
    final rating = review['rating'] as int;
    final initials = (review['customerName'] as String)
        .split(' ')
        .map((w) => w.isNotEmpty ? w[0] : '')
        .take(2)
        .join();

    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: avatar + name + date
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: context.teal.withAlpha(20),
                child: Text(
                  initials,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: context.teal,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review['customerName'] as String,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: context.onSurface,
                      ),
                    ),
                    Text(
                      review['projectTitle'] as String,
                      style: TextStyle(fontSize: 11, color: context.secondary),
                    ),
                  ],
                ),
              ),
              Text(
                review['date'] as String,
                style: TextStyle(fontSize: 11, color: context.tertiary),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Stars
          Row(
            children: List.generate(
              5,
              (i) => Icon(
                i < rating ? Icons.star : Icons.star_border,
                size: 15,
                color: Colors.amber.shade500,
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Comment
          Text(
            review['comment'] as String,
            style: TextStyle(
              fontSize: 13,
              color: context.secondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
