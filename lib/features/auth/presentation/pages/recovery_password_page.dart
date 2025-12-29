import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../widgets/rounded_input.dart';

class RecoveryPasswordPage extends StatefulWidget {
  const RecoveryPasswordPage({super.key});

  @override
  State<RecoveryPasswordPage> createState() => _RecoveryPasswordPageState();
}

class _RecoveryPasswordPageState extends State<RecoveryPasswordPage> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _loadSavedEmail();
  }

  Future<void> _loadSavedEmail() async {
    final sp = await SharedPreferences.getInstance();
    final email = sp.getString('saved_email');
    if (email != null) _emailController.text = email;
  }

  Future<void> _onContinue() async {
    if (_formKey.currentState?.validate() ?? false) {
      final sp = await SharedPreferences.getInstance();
      await sp.setString('saved_email', _emailController.text.trim());

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Verification code sent (mock).')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final scaffoldBg = brightness == Brightness.light
        ? const Color(0xFFF5F6F8)
        : const Color(0xFF0E161B);

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 45),
                  Center(
                    child: Column(
                      children: [
                        Text(
                          'Recovery Password',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: brightness == Brightness.light
                                ? Colors.black87
                                : Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Please Enter Your Email Address To Receive a Verification Code',
                          style: TextStyle(
                            fontSize: 13,
                            color: brightness == Brightness.light
                                ? Colors.black45
                                : Colors.white60,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),
                  Text(
                    'Email Address',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: brightness == Brightness.light
                          ? Colors.black87
                          : Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Form(
                    key: _formKey,
                    child: RoundedInput(
                      controller: _emailController,
                      hintText: 'Enter your email',
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty)
                          return 'Enter your email';
                        final re = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                        if (!re.hasMatch(v.trim()))
                          return 'Enter a valid email';
                        return null;
                      },
                    ),
                  ),

                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _onContinue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF66A7E6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Continue',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
            Positioned(
              left: 20,
              top: 20,
              child: GestureDetector(
                onTap: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  }
                },
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: brightness == Brightness.light
                      ? Colors.white
                      : const Color(0x141414),
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    size: 18,
                    color: brightness == Brightness.light
                        ? Colors.black87
                        : Colors.white70,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
