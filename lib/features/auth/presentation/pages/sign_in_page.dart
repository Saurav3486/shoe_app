import 'package:flutter/material.dart';
import '../../../../routes/name_routes.dart';
import '../widgets/rounded_input.dart';
import 'package:get/get.dart';
import 'package:test/features/auth/controller/auth_controller.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  String? _emailValidator(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter email';
    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    if (!emailRegex.hasMatch(v.trim())) return 'Enter valid email';
    return null;
  }

  String? _passwordValidator(String? v) {
    if (v == null || v.isEmpty) return 'Please enter password';
    if (v.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  void _submit() {
    final ok = _formKey.currentState?.validate() ?? false;
    if (!ok) return;

    final controller = Get.find<AuthController>();
    controller.login(_email.text, _password.text);
    Get.toNamed(NameRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final scaffoldBg = brightness == Brightness.light
        ? const Color(0xFFF5F6F8)
        : const Color(0xFF0E161B);

    final size = MediaQuery.of(context).size;
    final vh = size.height;
    final double horizontalPadding = 20.0;
    final double topGap = (vh < 700) ? 8 : 18;
    final double titleGap = (vh < 700) ? 20 : 26;
    final double fieldSpacing = (vh < 700) ? 12 : 16;
    final double controlSpacing = (vh < 700) ? 10 : 16;
    final double footerHeightReserve = 70.0;
    final double keyboardInset = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      backgroundColor: scaffoldBg,
      resizeToAvoidBottomInset: false, // keep footer behavior as before
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    8,
                    horizontalPadding,
                    16 + footerHeightReserve + keyboardInset,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: topGap),
                        Align(
                          alignment: Alignment.centerLeft,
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
                        SizedBox(height: titleGap),
                        Center(
                          child: Column(
                            children: [
                              Text(
                                'Hello Again!',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: brightness == Brightness.light
                                      ? Colors.black87
                                      : Colors.white,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "Welcome Back You’ve Been Missed!",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: brightness == Brightness.light
                                      ? Colors.black45
                                      : Colors.white60,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 26),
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
                        RoundedInput(
                          controller: _email,
                          hintText: 'Enter your email',
                          keyboardType: TextInputType.emailAddress,
                          focusNode: _emailFocus,
                          validator: _emailValidator,
                        ),
                        SizedBox(height: fieldSpacing),
                        Text(
                          'Password',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: brightness == Brightness.light
                                ? Colors.black87
                                : Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 8),
                        RoundedInput(
                          controller: _password,
                          hintText: 'Enter your password',
                          isPassword: true,
                          focusNode: _passwordFocus,
                          validator: _passwordValidator,
                        ),
                        SizedBox(height: controlSpacing / 2),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () => Navigator.pushNamed(
                              context,
                              NameRoutes.recoveryPassword,
                            ),
                            child: Text(
                              'Recovery Password',
                              style: TextStyle(
                                color: brightness == Brightness.light
                                    ? Colors.black54
                                    : Colors.white60,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: controlSpacing),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF66A7E6),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(28),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Sign In',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              backgroundColor: brightness == Brightness.light
                                  ? Colors.white
                                  : const Color(0xFF0E1215),
                              side: const BorderSide(color: Colors.transparent),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(28),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/home/google_logo.png',
                                  width: 22,
                                  height: 22,
                                  fit: BoxFit.contain,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  'Sign in with google',
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: brightness == Brightness.light
                                        ? Colors.black87
                                        : Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
              if (keyboardInset == 0)
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      bottom: 80.0,
                      left: 20,
                      right: 20,
                      top: 8,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't Have An Account? ",
                          style: TextStyle(
                            color: brightness == Brightness.light
                                ? Colors.black54
                                : Colors.white60,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pushNamed(
                            context,
                            NameRoutes.createAccount,
                          ),
                          child: Text(
                            'Sign Up For Free',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: brightness == Brightness.light
                                  ? Colors.black87
                                  : Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}
