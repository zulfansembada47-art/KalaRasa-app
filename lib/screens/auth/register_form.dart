import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../services/api_service.dart';
import '../../widgets/primary_button.dart';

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

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Nama Lengkap',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          TextFormField(
            controller: _namaController,
            style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary),
            decoration: const InputDecoration(
              hintText: 'Contoh: Nadya Larasati',
              prefixIcon: Icon(
                Icons.person_outline_rounded,
                size: 18,
                color: AppColors.textMuted,
              ),
            ),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null,
          ),
          const SizedBox(height: 12),
          const Text(
            'Nomor WhatsApp',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          TextFormField(
            controller: _waController,
            keyboardType: TextInputType.phone,
            style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary),
            decoration: const InputDecoration(
              hintText: '0812-8841-9023',
              prefixIcon: Icon(
                Icons.phone_outlined,
                size: 18,
                color: AppColors.textMuted,
              ),
            ),
            validator: (v) => (v == null || v.trim().length < 8)
                ? 'Nomor WhatsApp tidak valid'
                : null,
          ),
          const SizedBox(height: 12),
          const Text(
            'Email',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary),
            decoration: const InputDecoration(
              hintText: 'nama@email.com',
              prefixIcon: Icon(
                Icons.mail_outline_rounded,
                size: 18,
                color: AppColors.textMuted,
              ),
            ),
            validator: (v) =>
                (v == null || !v.contains('@')) ? 'Email tidak valid' : null,
          ),
          const SizedBox(height: 12),
          const Text(
            'Kata Sandi',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          TextFormField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary),
            decoration: InputDecoration(
              hintText: 'Minimal 6 karakter',
              prefixIcon: const Icon(
                Icons.lock_outline_rounded,
                size: 18,
                color: AppColors.textMuted,
              ),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() => _obscurePassword = !_obscurePassword);
                },
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 18,
                  color: AppColors.textMuted,
                ),
              ),
            ),
            validator: (v) => (v == null || v.length < 6)
                ? 'Kata sandi minimal 6 karakter'
                : null,
          ),
          const SizedBox(height: 20),
          PrimaryButton(
            label: 'Daftar Akun',
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
