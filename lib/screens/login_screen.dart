import 'package:flutter/material.dart';
import 'profile_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo UTH (Sử dụng icon hoặc ảnh nếu có)
            const Icon(Icons.task_alt, size: 100, color: Colors.blue),
            const SizedBox(height: 20),
            const Text(
              "SmartTasks",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const Text("A simple and efficient to-do app"),
            const SizedBox(height: 60),
            const Text("Welcome", style: TextStyle(fontSize: 18)),
            const Text("Ready to explore? Log in to get started."),
            const SizedBox(height: 30),

            // Nút đăng nhập giả lập (Bypass)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Colors.grey),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.login, color: Colors.red),
                label: const Text(
                  "SIGN IN WITH GOOGLE",
                  style: TextStyle(color: Colors.black),
                ),
                onPressed: () {
                  // 1. Thông báo kết quả (Yêu cầu đề bài)
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Đăng nhập thành công!")),
                  );

                  // 2. Điều hướng vào màn hình chi tiết (Yêu cầu đề bài)
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
