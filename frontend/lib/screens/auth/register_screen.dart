import 'package:flutter/material.dart';
import 'package:vsahha/dashboard/dashboard_screen.dart';
import 'package:vsahha/utils/colors.dart';
import 'package:vsahha/widgets/primary_button.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController nicknameCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();
  final TextEditingController confirmCtrl = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  String passwordStrength = "";

  // 🔴 SnackBar Alert
  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        content: Row(
          children: [
            const Icon(Icons.error, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔐 Password strength
  void checkPasswordStrength(String value) {
    final hasUpper = value.contains(RegExp(r'[A-Z]'));
    final hasLower = value.contains(RegExp(r'[a-z]'));
    final hasDigit = value.contains(RegExp(r'[0-9]'));
    final hasSymbol = value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    setState(() {
      if (value.isEmpty) {
        passwordStrength = "";
      } else if (hasUpper && hasLower && hasDigit && hasSymbol) {
        passwordStrength = "Strong password";
      } else {
        passwordStrength = "Weak password";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER
            Container(
              height: 260,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(40),
                ),
              ),
              child: const Center(
                child: Text(
                  "REGISTER",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // INPUTS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Full Name
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      hintText: "Full Name",
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Nickname
                  TextField(
                    controller: nicknameCtrl,
                    decoration: const InputDecoration(
                      hintText: "Nickname / Family Name",
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Email
                  TextField(
                    controller: emailCtrl,
                    decoration: const InputDecoration(
                      hintText: "Email",
                      prefixIcon: Icon(Icons.email),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Phone
                  TextField(
                    controller: phoneCtrl,
                    decoration: const InputDecoration(
                      hintText: "Phone Number",
                      prefixIcon: Icon(Icons.phone),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Password
                  TextField(
                    controller: passwordCtrl,
                    obscureText: _obscurePassword,
                    onChanged: checkPasswordStrength,
                    decoration: InputDecoration(
                      hintText: "Password",
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(_obscurePassword
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),

                  // Password Strength
                  if (passwordStrength.isNotEmpty)
                    Text(
                      passwordStrength,
                      style: TextStyle(
                        color: passwordStrength == "Strong password"
                            ? Colors.green
                            : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  const SizedBox(height: 12),

                  // Confirm Password
                  TextField(
                    controller: confirmCtrl,
                    obscureText: _obscureConfirm,
                    decoration: InputDecoration(
                      hintText: "Confirm Password",
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(_obscureConfirm
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () {
                          setState(() {
                            _obscureConfirm = !_obscureConfirm;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // SIGN UP BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: PrimaryButton(
                text: "Sign Up",
                onPressed: () {
                  final name = nameCtrl.text.trim();
                  final nickname = nicknameCtrl.text.trim();
                  final email = emailCtrl.text.trim();
                  final phone = phoneCtrl.text.trim();
                  final password = passwordCtrl.text;
                  final confirm = confirmCtrl.text;

                  // VALIDATION
                  if (name.isEmpty ||
                      nickname.isEmpty ||
                      email.isEmpty ||
                      phone.isEmpty ||
                      password.isEmpty ||
                      confirm.isEmpty) {
                    showError("All fields are required");
                    return;
                  }

                  if (!email.contains("@")) {
                    showError("Invalid email address");
                    return;
                  }

                  // SIMULATION: EMAIL ALREADY USED
                  if (email == "test@gmail.com") {
                    showError("Email already used. Please login.");
                    return;
                  }

                  // PASSWORD CHECK
                  final hasUpper = password.contains(RegExp(r'[A-Z]'));
                  final hasLower = password.contains(RegExp(r'[a-z]'));
                  final hasDigit = password.contains(RegExp(r'[0-9]'));
                  final hasSymbol =
                      password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

                  if (!(hasUpper && hasLower && hasDigit && hasSymbol)) {
                    showError(
                        "Password must contain uppercase, lowercase, number & symbol");
                    return;
                  }

                  // CONFIRM PASSWORD MATCH
                  if (password != confirm) {
                    showError("Passwords do not match");
                    return;
                  }

                  // ✅ SUCCESS → Navigate to Dashboard
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DashboardScreen(),
                    ),
                  );

                  // Optional: Show success message
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      backgroundColor: Colors.green,
                      content: Text("Registration successful ✅"),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            // BACK TO LOGIN
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Already a member? Sign in"),
            ),
          ],
        ),
      ),
    );
  }
}