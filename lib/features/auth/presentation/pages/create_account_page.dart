import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import '../../../../routes/name_routes.dart';
import '../widgets/rounded_input.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  // kept in case you want to control scrolling later; no auto-scroll performed
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  String? _nameValidator(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter your name';
    if (v.trim().length < 2) return 'Enter a valid name';
    return null;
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

    // TODO: call your backend to create account
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Account created (demo)')));

    // after success navigate / close as needed
    Get.toNamed(NameRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final scaffoldBg = brightness == Brightness.light
        ? const Color(0xFFF5F6F8)
        : const Color(0xFF0E161B);

    final double horizontalPadding = 20.0;
    final double bottomReserve = 96.0; // space so scroll stops above footer

    // keyboard inset > 0 when keyboard is visible
    final double keyboardInset = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      backgroundColor: scaffoldBg,

      // don't let Scaffold resize body when keyboard opens — prevents footer moving up
      resizeToAvoidBottomInset: false,

      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Column(
            children: [
              // scrollable content
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    10,
                    horizontalPadding,
                    16 +
                        bottomReserve +
                        keyboardInset, // reserve footer + include keyboard inset
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),

                        // BACK BUTTON (same as SignIn)
                        GestureDetector(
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

                        const SizedBox(height: 20),

                        // TITLE
                        Center(
                          child: Column(
                            children: [
                              Text(
                                'Create Account',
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
                                "Let’s Create Account Together",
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

                        const SizedBox(height: 26),

                        // NAME FIELD
                        Text(
                          'Your Name',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: brightness == Brightness.light
                                ? Colors.black87
                                : Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 8),
                        RoundedInput(
                          controller: _name,
                          hintText: 'Enter your name',
                          validator: _nameValidator,
                        ),

                        const SizedBox(height: 16),

                        // EMAIL FIELD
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
                          validator: _emailValidator,
                        ),

                        const SizedBox(height: 16),

                        // PASSWORD FIELD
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
                          validator: _passwordValidator,
                        ),

                        const SizedBox(height: 26),

                        // SIGN UP BUTTON — now runs validation instead of navigating directly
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
                              'Sign Up',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // GOOGLE BUTTON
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

                        // RESERVE SPACE FOR FOOTER
                        SizedBox(height: bottomReserve),
                      ],
                    ),
                  ),
                ),
              ),

              // FOOTER: shown only when keyboard is closed so it never moves above keyboard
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
                          'Already Have An Account? ',
                          style: TextStyle(
                            color: brightness == Brightness.light
                                ? Colors.black54
                                : Colors.white60,
                          ),
                        ),
                        GestureDetector(
                          onTap: () =>
                              Navigator.pushNamed(context, NameRoutes.signIn),
                          child: Text(
                            'Sign In',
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
