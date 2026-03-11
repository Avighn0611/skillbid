import 'package:flutter/material.dart';
import '../theme.dart';
import '../services/theme_service.dart';
import 'worker_edit_profile_screen.dart';
import 'worker_reviews_screen.dart';
import 'payment_methods_screen.dart';
import 'notifications_screen.dart';
import 'about_screen.dart';
import 'welcome_screen.dart';

class WorkerProfileScreen extends StatelessWidget {
  const WorkerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: AppBar(
        backgroundColor: context.surface,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        title: Text(
          'My Profile',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
            color: context.onSurface,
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
              icon: Icon(Icons.settings_outlined,
                  color: context.onSurface, size: 20),
              constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ── Avatar + info card ──
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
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
                children: [
                  // Avatar
                  Stack(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF0D9488), Color(0xFF14B8A6)],
                          ),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF0D9488).withAlpha(40),
                              blurRadius: 16,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.person, size: 40, color: Colors.white),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: context.surface,
                            shape: BoxShape.circle,
                            border: Border.all(color: context.surface, width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: context.shadow,
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Icon(Icons.camera_alt, size: 12, color: context.secondary),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  Text(
                    'Rajan Mehta',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: context.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Waterproofing & Civil Work',
                    style: TextStyle(fontSize: 13, color: context.secondary),
                  ),
                  const SizedBox(height: 8),

                  // Rating row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ...List.generate(5, (i) => Icon(
                        i < 4 ? Icons.star : Icons.star_half,
                        size: 16,
                        color: Colors.amber.shade600,
                      )),
                      const SizedBox(width: 6),
                      Text(
                        '4.7  ·  38 reviews',
                        style: TextStyle(fontSize: 12, color: context.secondary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Stats row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _StatBadge('42', 'Jobs Done'),
                      _divider(context),
                      _StatBadge('3', 'Active'),
                      _divider(context),
                      _StatBadge('₹2.4L', 'Earned'),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Skills chips
                  const Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    alignment: WrapAlignment.center,
                    children: [
                      _SkillChip('Waterproofing'),
                      _SkillChip('Plastering'),
                      _SkillChip('Tiling'),
                      _SkillChip('Civil Work'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ── Availability toggle card ──
            _AvailabilityCard(),
            const SizedBox(height: 16),

            // ── Account menu ──
            _MenuCard(
              children: [
                _MenuItem(
                  icon: Icons.person_outline,
                  label: 'Edit Profile',
                  color: const Color(0xFF0D9488),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const WorkerEditProfileScreen()),
                  ),
                ),
                _MenuDivider(),
                _MenuItem(
                  icon: Icons.star_outline,
                  label: 'My Reviews',
                  color: const Color(0xFFD97706),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const WorkerReviewsScreen()),
                  ),
                ),
                _MenuDivider(),
                _MenuItem(
                  icon: Icons.account_balance_outlined,
                  label: 'Bank Account & Payments',
                  color: const Color(0xFF2563EB),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PaymentMethodsScreen()),
                  ),
                ),
                _MenuDivider(),
                _MenuItem(
                  icon: Icons.notifications_outlined,
                  label: 'Notifications',
                  color: const Color(0xFF9333EA),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            _MenuCard(
              children: [
                const _DarkModeToggle(),
                _MenuDivider(),
                _MenuItem(
                  icon: Icons.help_outline,
                  label: 'Help & Support',
                  color: const Color(0xFF059669),
                  onTap: () {},
                ),
                _MenuDivider(),
                _MenuItem(
                  icon: Icons.info_outline,
                  label: 'About SkillBid',
                  color: const Color(0xFF6B7280),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AboutScreen()),
                  ),
                ),
                _MenuDivider(),
                _MenuItem(
                  icon: Icons.logout,
                  label: 'Log Out',
                  color: const Color(0xFFDC2626),
                  onTap: () => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                    (_) => false,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _divider(BuildContext context) => Container(
        width: 1,
        height: 30,
        color: context.border,
        margin: const EdgeInsets.symmetric(horizontal: 20),
      );
}

// ── Availability card ──
class _AvailabilityCard extends StatefulWidget {
  @override
  State<_AvailabilityCard> createState() => _AvailabilityCardState();
}

class _AvailabilityCardState extends State<_AvailabilityCard> {
  bool _available = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: (_available ? Colors.green : context.secondary).withAlpha(20),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.circle,
              size: 14,
              color: _available ? Colors.green.shade600 : context.secondary,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Available for new jobs',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: context.onSurface,
                  ),
                ),
                Text(
                  _available ? 'Clients can contact you' : 'You are offline',
                  style: TextStyle(fontSize: 11, color: context.secondary),
                ),
              ],
            ),
          ),
          Switch(
            value: _available,
            onChanged: (v) => setState(() => _available = v),
            activeThumbColor: context.teal,
          ),
        ],
      ),
    );
  }
}

// ── Helpers ──
class _StatBadge extends StatelessWidget {
  final String value;
  final String label;

  const _StatBadge(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: context.onSurface,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: context.secondary,
          ),
        ),
      ],
    );
  }
}

class _SkillChip extends StatelessWidget {
  final String label;
  const _SkillChip(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: context.teal.withAlpha(15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.teal.withAlpha(40)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: context.teal,
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final List<Widget> children;
  const _MenuCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Column(children: children),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: color.withAlpha(20),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: color),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: context.onSurface,
                ),
              ),
            ),
            Icon(Icons.chevron_right, size: 18, color: context.border),
          ],
        ),
      ),
    );
  }
}

class _MenuDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Divider(height: 1, indent: 66, color: context.subtle);
  }
}

class _DarkModeToggle extends StatelessWidget {
  const _DarkModeToggle();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (ctx, mode, child) {
        final isDark = mode == ThemeMode.dark ||
            (mode == ThemeMode.system &&
                MediaQuery.platformBrightnessOf(context) == Brightness.dark);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF6366F1).withAlpha(20),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.dark_mode_outlined,
                    size: 18, color: Color(0xFF6366F1)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  'Dark Mode',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: context.onSurface,
                  ),
                ),
              ),
              Switch(
                value: isDark,
                activeThumbColor: context.teal,
                onChanged: (val) {
                  themeNotifier.value =
                      val ? ThemeMode.dark : ThemeMode.light;
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
