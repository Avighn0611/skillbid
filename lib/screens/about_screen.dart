import 'package:flutter/material.dart';
import '../theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          'About SkillBid',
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Hero ──
            Container(
              width: double.infinity,
              color: context.surface,
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF0D9488), Color(0xFF14B8A6)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0D9488).withAlpha(50),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.handyman, size: 36, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'SkillBid',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: context.onSurface,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Connecting skilled workers with clients',
                    style: TextStyle(fontSize: 13, color: context.secondary),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: context.subtle,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Version 1.0.0 (Beta)',
                      style: TextStyle(fontSize: 12, color: context.secondary),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Mission ──
            _Section(
              title: 'Our Mission',
              body:
                  'SkillBid is built on the belief that skilled work deserves fair recognition and fair pay. We bridge the gap between homeowners and trusted local workers — making the hiring process transparent, competitive, and hassle-free for everyone involved.',
            ),

            _Section(
              title: 'How It Works',
              body:
                  'Clients post their projects and receive bids from verified local workers. Workers compete fairly on quality and price. Once a bid is accepted, both parties track milestones, communicate directly, and close the job with confidence.',
            ),

            _Section(
              title: 'For Workers',
              body:
                  'No more middlemen. Workers on SkillBid get direct access to real job leads, build their reputation through reviews, and manage their work all in one place. Set your own rates and grow your business on your own terms.',
            ),

            _Section(
              title: 'For Clients',
              body:
                  'Get multiple bids for any home project — painting, plumbing, carpentry, waterproofing, and more. Compare profiles, read reviews, and pick the right worker with full confidence. No surprises.',
            ),

            // ── Info tiles ──
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Container(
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
                    _InfoTile(
                      icon: Icons.location_on_outlined,
                      label: 'Headquarters',
                      value: 'Mumbai, India',
                    ),
                    Divider(height: 1, indent: 56, color: context.subtle),
                    _InfoTile(
                      icon: Icons.email_outlined,
                      label: 'Contact',
                      value: 'hello@skillbid.in',
                    ),
                    Divider(height: 1, indent: 56, color: context.subtle),
                    _InfoTile(
                      icon: Icons.language_outlined,
                      label: 'Website',
                      value: 'www.skillbid.in',
                    ),
                    Divider(height: 1, indent: 56, color: context.subtle),
                    _InfoTile(
                      icon: Icons.people_outline,
                      label: 'Workers on Platform',
                      value: '12,000+',
                    ),
                    Divider(height: 1, indent: 56, color: context.subtle),
                    _InfoTile(
                      icon: Icons.handshake_outlined,
                      label: 'Jobs Completed',
                      value: '48,500+',
                    ),
                  ],
                ),
              ),
            ),

            // ── Legal ──
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              child: Column(
                children: [
                  _LegalLink('Privacy Policy'),
                  const SizedBox(height: 8),
                  _LegalLink('Terms of Service'),
                  const SizedBox(height: 8),
                  _LegalLink('Cookie Policy'),
                  const SizedBox(height: 24),
                  Text(
                    '© 2026 SkillBid Technologies Pvt. Ltd.\nAll rights reserved.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11, color: context.tertiary, height: 1.6),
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

class _Section extends StatelessWidget {
  final String title;
  final String body;

  const _Section({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Container(
        width: double.infinity,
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
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: context.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              style: TextStyle(
                fontSize: 13,
                color: context.secondary,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: context.secondary),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: TextStyle(fontSize: 13, color: context.secondary),
            ),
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
}

class _LegalLink extends StatelessWidget {
  final String label;
  const _LegalLink(this.label);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          color: context.teal,
          fontWeight: FontWeight.w500,
          decoration: TextDecoration.underline,
          decorationColor: context.teal,
        ),
      ),
    );
  }
}
