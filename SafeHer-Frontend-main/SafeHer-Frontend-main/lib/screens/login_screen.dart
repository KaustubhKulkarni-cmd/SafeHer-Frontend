import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:safeher/main_shell.dart';
import 'package:safeher/screens/signup_screen.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  final TextEditingController loginController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  bool _isLoading = false;
  late AnimationController _bgAnimController;

  @override
  void initState() {
    super.initState();
    _bgAnimController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 10),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _bgAnimController.dispose();
    loginController.dispose();
    passController.dispose();
    super.dispose();
  }

  Future<bool> loginUser(String email, String password) async {
    final url = Uri.parse("https://safeher-backend-ywcs.onrender.com/api/auth/login");
    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      print("Login error: $e");
    }
    return false;
  }

  void _handleLogin() async {
    if (loginController.text.isEmpty || passController.text.isEmpty) return;

    setState(() => _isLoading = true);
    bool success = await loginUser(loginController.text, passController.text);
    setState(() => _isLoading = false);

    if (success && mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainShell()),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Failed"), backgroundColor: Colors.redAccent),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.kBg,
      body: Stack(
        children: [
          // Animated Background Gradient
          AnimatedBuilder(
            animation: _bgAnimController,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment(
                      -1.0 + 2.0 * _bgAnimController.value,
                      -1.0,
                    ),
                    end: Alignment(
                      1.0 - 2.0 * _bgAnimController.value,
                      1.0,
                    ),
                    colors: const [
                      Color(0xFFFFD1E8),
                      Color(0xFFE4D9FF),
                      Color(0xFFFFD1E8),
                    ],
                  ),
                ),
              );
            },
          ),
          
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo and Title
                    const Hero(
                      tag: 'app_logo',
                      child: Image(image: AssetImage('assets/logo.png'), width: 100, height: 100),
                    ),
                    SizedBox(height: 16),
                    Text("SafeHer AI", style: context.kHeadline),
                    SizedBox(height: 8),
                    Text("Your safety companion", style: TextStyle(color: context.kSubtext, fontSize: 14)),
                    SizedBox(height: 32),

                    // Glassmorphism Login Card
                    ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                        child: Container(
                          padding: EdgeInsets.all(28),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.white.withOpacity(0.8), width: 1.5),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 24, offset: Offset(0, 10)),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Welcome Back",
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: context.kText),
                              ),
                              SizedBox(height: 6),
                              Text("Please sign in to continue", style: TextStyle(color: context.kSubtext, fontSize: 13)),
                              SizedBox(height: 24),

                              _CompactTextField(
                                controller: loginController,
                                hint: 'Email Address',
                                icon: Icons.email_outlined,
                              ),
                              SizedBox(height: 16),
                              _CompactTextField(
                                controller: passController,
                                hint: 'Password',
                                icon: Icons.lock_outline_rounded,
                                isPassword: true,
                              ),
                              
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: () {},
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                    minimumSize: Size.zero,
                                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text("Forgot Password?", style: TextStyle(color: kPink, fontSize: 12, fontWeight: FontWeight.w600)),
                                ),
                              ),
                              SizedBox(height: 16),

                              _isLoading
                                  ? Center(child: CircularProgressIndicator(color: kPink))
                                  : GradientButton(
                                      label: 'Sign In',
                                      onTap: _handleLogin,
                                    ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    
                    // Sign Up Link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have an account? ", style: TextStyle(color: context.kSubtext)),
                        GestureDetector(
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupScreen())),
                          child: Text("Sign Up", style: TextStyle(color: kPurple, fontWeight: FontWeight.w700)),
                        ),
                      ],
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

// ─── Compact Text Field ───────────────────────────────────────────────────────
class _CompactTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool isPassword;

  const _CompactTextField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        style: TextStyle(fontSize: 14, color: context.kText, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: context.kSubtext, fontSize: 14),
          prefixIcon: Icon(icon, color: context.kSubtext, size: 20),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        ),
      ),
    );
  }
}