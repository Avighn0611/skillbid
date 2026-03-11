import 'package:flutter/material.dart';
import '../theme.dart';
import '../services/auth_service.dart';
import 'client_shell.dart';
import 'worker_shell.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLogin = true;

  void _switchMode() => setState(() => _isLogin = !_isLogin);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          transitionBuilder: (child, anim) =>
              FadeTransition(opacity: anim, child: child),
          child: _isLogin
              ? _LoginForm(key: const ValueKey('login'), onSwitch: _switchMode)
              : _SignupForm(key: const ValueKey('signup'), onSwitch: _switchMode),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Login form
// ─────────────────────────────────────────────
class _LoginForm extends StatefulWidget {
  final VoidCallback onSwitch;
  const _LoginForm({super.key, required this.onSwitch});

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final email = _emailCtrl.text.trim();
    final pass = _passCtrl.text;

    if (email.isEmpty || pass.isEmpty) {
      _showError('Please fill in all fields');
      return;
    }

    setState(() => _loading = true);
    final result = await AuthService.login(email, pass);
    if (!mounted) return;
    setState(() => _loading = false);

    if (result.success) {
      _navigateByRole(result.role!);
    } else {
      _showError(result.error ?? 'Login failed');
    }
  }

  void _navigateByRole(String role) {
    final dest = role == 'worker'
        ? const WorkerShell()
        : const ClientShell();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => dest),
      (_) => false,
    );
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 3)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 48),

          // Back button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: context.subtle,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.arrow_back, size: 20, color: context.onSurface),
            ),
          ),
          const SizedBox(height: 32),

          Text(
            'Welcome back',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: context.onSurface,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Log in to continue',
            style: TextStyle(fontSize: 15, color: context.secondary),
          ),
          const SizedBox(height: 36),

          _AuthField(
            controller: _emailCtrl,
            label: 'Email',
            hint: 'you@example.com',
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 14),
          _AuthField(
            controller: _passCtrl,
            label: 'Password',
            hint: '••••••••',
            obscure: _obscure,
            suffix: IconButton(
              icon: Icon(
                _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                size: 18,
                color: context.secondary,
              ),
              onPressed: () => setState(() => _obscure = !_obscure),
            ),
          ),
          const SizedBox(height: 28),

          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _loading ? null : _submit,
              style: FilledButton.styleFrom(
                backgroundColor: context.teal,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _loading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text(
                      'Log In',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                    ),
            ),
          ),
          const SizedBox(height: 24),

          Center(
            child: GestureDetector(
              onTap: widget.onSwitch,
              child: RichText(
                text: TextSpan(
                  text: 'New user?  ',
                  style: TextStyle(fontSize: 14, color: context.secondary),
                  children: [
                    TextSpan(
                      text: 'Create an account',
                      style: TextStyle(
                        color: context.teal,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Sign-up form
// ─────────────────────────────────────────────
class _SignupForm extends StatefulWidget {
  final VoidCallback onSwitch;
  const _SignupForm({super.key, required this.onSwitch});

  @override
  State<_SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<_SignupForm> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  String _role = 'client';
  bool _loading = false;
  bool _obscure = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _locationCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _nameCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final pass = _passCtrl.text;
    final location = _locationCtrl.text.trim();

    if (name.isEmpty || phone.isEmpty || email.isEmpty || pass.isEmpty || location.isEmpty) {
      _showError('Please fill in all fields');
      return;
    }
    if (pass.length < 6) {
      _showError('Password must be at least 6 characters');
      return;
    }

    setState(() => _loading = true);
    final result = await AuthService.signup(
      SignupData(
        name: name,
        phone: phone,
        email: email,
        password: pass,
        location: location,
        role: _role,
      ),
    );
    if (!mounted) return;
    setState(() => _loading = false);

    if (result.success) {
      _navigateByRole(result.role!);
    } else {
      _showError(result.error ?? 'Sign up failed');
    }
  }

  void _navigateByRole(String role) {
    final dest = role == 'worker'
        ? const WorkerShell()
        : const ClientShell();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => dest),
      (_) => false,
    );
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 3)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 48),

          // Back button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: context.subtle,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.arrow_back, size: 20, color: context.onSurface),
            ),
          ),
          const SizedBox(height: 32),

          Text(
            'Create account',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: context.onSurface,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Join SkillBid today',
            style: TextStyle(fontSize: 15, color: context.secondary),
          ),
          const SizedBox(height: 28),

          // ── Role toggle ──
          Container(
            decoration: BoxDecoration(
              color: context.subtle,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(4),
            child: Row(
              children: [
                _RoleTab(
                  label: 'I need work done',
                  icon: Icons.home_repair_service_outlined,
                  selected: _role == 'client',
                  onTap: () => setState(() => _role = 'client'),
                ),
                _RoleTab(
                  label: 'I am a worker',
                  icon: Icons.construction_outlined,
                  selected: _role == 'worker',
                  onTap: () => setState(() => _role = 'worker'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          _AuthField(
            controller: _nameCtrl,
            label: 'Full Name',
            hint: 'Dhruv Sharma',
            keyboardType: TextInputType.name,
          ),
          const SizedBox(height: 12),
          _AuthField(
            controller: _phoneCtrl,
            label: 'Phone Number',
            hint: '+91 98765 43210',
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 12),
          _AuthField(
            controller: _emailCtrl,
            label: 'Email',
            hint: 'you@example.com',
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 12),
          _AuthField(
            controller: _locationCtrl,
            label: 'City / Location',
            hint: 'Mumbai',
            keyboardType: TextInputType.text,
          ),
          const SizedBox(height: 12),
          _AuthField(
            controller: _passCtrl,
            label: 'Password',
            hint: '••••••••',
            obscure: _obscure,
            suffix: IconButton(
              icon: Icon(
                _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                size: 18,
                color: context.secondary,
              ),
              onPressed: () => setState(() => _obscure = !_obscure),
            ),
          ),
          const SizedBox(height: 28),

          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _loading ? null : _submit,
              style: FilledButton.styleFrom(
                backgroundColor: context.teal,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _loading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text(
                      'Create Account',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                    ),
            ),
          ),
          const SizedBox(height: 20),

          Center(
            child: GestureDetector(
              onTap: widget.onSwitch,
              child: RichText(
                text: TextSpan(
                  text: 'Already have an account?  ',
                  style: TextStyle(fontSize: 14, color: context.secondary),
                  children: [
                    TextSpan(
                      text: 'Log in',
                      style: TextStyle(
                        color: context.teal,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Shared widgets
// ─────────────────────────────────────────────
class _AuthField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final TextInputType keyboardType;
  final bool obscure;
  final Widget? suffix;

  const _AuthField({
    required this.controller,
    required this.label,
    required this.hint,
    this.keyboardType = TextInputType.text,
    this.obscure = false,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscure,
      style: TextStyle(fontSize: 14, color: context.onSurface),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        suffixIcon: suffix,
        labelStyle: TextStyle(fontSize: 13, color: context.secondary),
        hintStyle: TextStyle(fontSize: 13, color: context.tertiary),
        filled: true,
        fillColor: context.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.teal, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}

class _RoleTab extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _RoleTab({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? context.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: Colors.black.withAlpha(15),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 20,
                color: selected ? context.teal : context.tertiary,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  color: selected ? context.onSurface : context.secondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
