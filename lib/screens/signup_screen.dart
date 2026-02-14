import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/signup_controller.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignupController>(
      init: SignupController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: const IconThemeData(color: Colors.black),
          ),
          body: Center(
            child: SingleChildScrollView(
              child: Container(
                width: 340,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Sign up",
                      style: TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    const Text("Create your account",
                        style: TextStyle(fontSize: 12)),
                    const SizedBox(height: 16),

                    Row(
                      children: [
                        authButton(label: "Google", icon: Icons.g_mobiledata),
                        const SizedBox(width: 12),
                        authButton(label: "Apple", icon: Icons.apple),
                      ],
                    ),

                    const SizedBox(height: 20),
                    const Text("Username*"),
                    const SizedBox(height: 8),
                    _inputField("JohnDoe",
                        controller: controller.nameController),

                    const SizedBox(height: 12),
                    const Text("Email*"),
                    const SizedBox(height: 8),
                    _inputField("john@gmail.com",
                        controller: controller.emailController),

                    const SizedBox(height: 12),
                    const Text("Password*"),
                    const SizedBox(height: 8),
                    _inputField("Password",
                        obscure: true,
                        controller: controller.passwordController),

                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5B7CFB),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: controller.isLoading
                            ? null
                            : controller.handleSignUp,
                        child: controller.isLoading
                            ? const CircularProgressIndicator(
                            color: Colors.white)
                            : const Text("Create Account",
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),

                    const SizedBox(height: 12),
                    Center(
                      child: GestureDetector(
                        onTap: () => Get.back(),
                        child: const Text(
                          "Already have an account? Log in",
                          style:
                          TextStyle(color: Color(0xFF5B7CFB)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _inputField(String hint,
      {bool obscure = false,
        required TextEditingController controller}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}

Widget authButton({required String label, required IconData icon}) {
  return Expanded(
    child: Container(
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Text("with $label",
              style: const TextStyle(fontSize: 14)),
        ],
      ),
    ),
  );
}
