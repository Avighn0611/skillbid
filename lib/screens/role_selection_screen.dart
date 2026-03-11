import 'package:flutter/material.dart';
import '../theme.dart';
import 'client_shell.dart';
import 'worker_shell.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              context.isDark
                  ? const Color(0xFF0D9488).withAlpha(20)
                  : const Color(0xFFF0FDFA),
              context.bg,
              context.isDark
                  ? const Color(0xFF9333EA).withAlpha(15)
                  : const Color(0xFFF5F3FF),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo with glow effect
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          const Color(0xFF0D9488),
                          const Color(0xFF14B8A6).withAlpha(200),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0D9488).withAlpha(60),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.handshake_outlined,
                      size: 48,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'SkillBid',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1,
                      color: context.onSurface,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Your skills. Your price.',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: context.secondary,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 56),

                  Text(
                    'Continue as',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: context.secondary,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Client button
                  _RoleButton(
                    icon: Icons.person_outline,
                    label: 'Client',
                    subtitle: 'Post projects & hire skilled workers',
                    filled: true,
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ClientShell(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 14),

                  // Worker button
                  _RoleButton(
                    icon: Icons.construction_outlined,
                    label: 'Worker',
                    subtitle: 'Find projects & bid on jobs',
                    filled: false,
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const WorkerShell(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.swap_horiz,
                          size: 14, color: context.tertiary),
                      const SizedBox(width: 6),
                      Text(
                        'You can switch roles anytime',
                        style: TextStyle(
                            fontSize: 12, color: context.tertiary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final bool filled;
  final VoidCallback onTap;

  const _RoleButton({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: filled ? context.onSurface : context.surface,
      borderRadius: BorderRadius.circular(16),
      elevation: filled ? 4 : 0,
      shadowColor: filled
          ? context.onSurface.withAlpha(60)
          : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: filled
                ? null
                : Border.all(color: context.border),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: filled
                      ? Colors.white.withAlpha(25)
                      : context.subtle,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon,
                    color: filled ? Colors.white : context.onSurface,
                    size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: filled ? Colors.white : context.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: filled
                            ? Colors.white.withAlpha(160)
                            : context.secondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: filled
                    ? Colors.white.withAlpha(120)
                    : context.tertiary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
