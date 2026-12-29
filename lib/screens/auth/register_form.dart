import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../services/api_service.dart';

const _maroon = Color(0xFF86292C);

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _waController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _namaController.dispose();
    _waController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ApiService.instance.register(
      nama: _namaController.text,
      nomorWhatsApp: _waController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  InputDecoration _dekorasi(String hint, IconData icon, {Widget? suffix}) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, size: 20, color: _maroon),
      suffixIcon: suffix,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _namaController,
            decoration: _dekorasi('Nama lengkap', Icons.person_outline_rounded),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null,
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _waController,
            keyboardType: TextInputType.phone,
            decoration: _dekorasi('Nomor WhatsApp', Icons.phone_outlined),
            validator: (v) => (v == null || v.trim().length < 8)
                ? 'Nomor WhatsApp tidak valid'
                : null,
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: _dekorasi('Email', Icons.mail_outline_rounded),
            validator: (v) =>
                (v == null || !v.contains('@')) ? 'Email tidak valid' : null,
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            decoration: _dekorasi(
              'Kata sandi (minimal 6 karakter)',
              Icons.lock_outline_rounded,
              suffix: IconButton(
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 20,
                  color: _maroon,
                ),
              ),
            ),
            validator: (v) => (v == null || v.length < 6)
                ? 'Kata sandi minimal 6 karakter'
                : null,
          ),
          const SizedBox(height: 20),
          _TombolDaftar(onTap: _submit),
        ],
      ),
    );
  }
}

class _TombolDaftar extends StatelessWidget {
  final VoidCallback onTap;

  const _TombolDaftar({required this.onTap});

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
                'Daftar Akun',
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