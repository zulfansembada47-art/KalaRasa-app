import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../services/api_service.dart';
import 'lupa_password_screen.dart';

const _maroon = Color(0xFF86292C);

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ApiService.instance.login(
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  void _info(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(pesan), behavior: SnackBarBehavior.floating),
    );
  }

  InputDecoration _dekorasi(String hint, IconData icon, {Widget? suffix}) {
    OutlineInputBorder garis(Color warna) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(color: warna),
    );
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: const Color.fromRGBO(134, 41, 44, 1)),
      suffixIcon: suffix,
      contentPadding: const EdgeInsets.symmetric(vertical: 20),
      enabledBorder: garis(AppColors.border),
      focusedBorder: garis(_maroon),
      errorBorder: garis(AppColors.dangerText),
      focusedErrorBorder: garis(AppColors.dangerText),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: _dekorasi('Email', Icons.mail_outline_rounded),
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Email wajib diisi';
              if (!v.contains('@')) return 'Format email tidak valid';
              return null;
            },
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            decoration: _dekorasi(
              'Password',
              Icons.lock_outline_rounded,
              suffix: IconButton(
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            validator: (v) => (v == null || v.length < 6)
                ? 'Password minimal 6 karakter'
                : null,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const LupaPasswordScreen()),
              ),
              style: TextButton.styleFrom(foregroundColor: _maroon),
              child: const Text(
                'Lupa Password?',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
          const SizedBox(height: 6),
          _TombolMasuk(onTap: _submit),
          const SizedBox(height: 20),
          const Row(
            children: [
              Expanded(child: Divider()),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 14),
                child: Text(
                  'atau masuk dengan',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                ),
              ),
              Expanded(child: Divider()),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: OutlinedButton(
              onPressed: () => _info('Login Google belum tersedia.'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textPrimary,
                side: const BorderSide(color: AppColors.border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'G',
                    style: TextStyle(
                      color: Color(0xFF4285F4),
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(width: 12),
                  Text(
                    'Masuk dengan Google',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TombolMasuk extends StatelessWidget {
  final VoidCallback onTap;

  const _TombolMasuk({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(32);
    return Material(
      color: Colors.transparent,
      child: Ink(
        width: double.infinity,
        height: 62,
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: const LinearGradient(
            colors: [Color(0xFFB23A3A), Color(0xFF7D2529)],
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x4086292C),
              blurRadius: 16,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: const Stack(
            alignment: Alignment.center,
            children: [
              Text(
                'Masuk',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Positioned(
                right: 12,
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.arrow_forward_rounded, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
