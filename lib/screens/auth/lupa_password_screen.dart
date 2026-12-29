import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';

const _maroon = Color(0xFF86292C);

class LupaPasswordScreen extends StatefulWidget {
  const LupaPasswordScreen({super.key});

  @override
  State<LupaPasswordScreen> createState() => _LupaPasswordScreenState();
}

class _LupaPasswordScreenState extends State<LupaPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _kirimOtp() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    // TODO: panggil API kirim OTP di sini
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pengiriman OTP belum tersedia.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(32);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Stack(
            children: [
              // Header foto
              SizedBox(
                height: 430,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      'assets/images/login_bg.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          const ColoredBox(color: Color(0xFF5A2A1C)),
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x59000000), Color(0xE64A1414)],
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.fromLTRB(24, 24, 24, 68),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Lupa\nPassword',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              height: 1.15,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Pulihkan akses ke akun Anda.',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Kartu putih
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 390),
                padding: const EdgeInsets.fromLTRB(24, 30, 24, 40),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Lupa Password',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Masukkan email untuk menerima kode verifikasi OTP.',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 22),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          hintText: 'Email akun',
                          prefixIcon: Icon(
                            Icons.mail_outline_rounded,
                            color: _maroon,
                          ),
                          contentPadding: EdgeInsets.symmetric(vertical: 20),
                        ),
                        validator: (v) => (v == null || !v.contains('@'))
                            ? 'Email tidak valid'
                            : null,
                      ),
                      const SizedBox(height: 20),
                      Material(
                        color: Colors.transparent,
                        child: Ink(
                          width: double.infinity,
                          height: 62,
                          decoration: BoxDecoration(
                            borderRadius: radius,
                            gradient: const LinearGradient(
                              colors: [Color(0xFFB23A3A), Color(0xFF7D2529)],
                            ),
                          ),
                          child: InkWell(
                            onTap: _kirimOtp,
                            borderRadius: radius,
                            child: const Stack(
                              alignment: Alignment.center,
                              children: [
                                Text(
                                  'Kirim Kode OTP',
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
                                    child: Icon(
                                      Icons.arrow_forward_rounded,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Center(
                        child: TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: TextButton.styleFrom(foregroundColor: _maroon),
                          child: const Text(
                            'Kembali ke Halaman Masuk',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}