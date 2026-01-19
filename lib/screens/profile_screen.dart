import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Hàm đẩy dữ liệu lên Cloud Firestore
  Future<void> _sendDataToFirebase(BuildContext context) async {
    print("Đang bắt đầu gửi dữ liệu...");
    try {
      await FirebaseFirestore.instance.collection('users').add({
        'name': 'Melissa Peters',
        'email': 'melpeters@gmail.com',
        'dob': '23/01/1995',
        'createdAt': FieldValue.serverTimestamp(),
      });
      print("Gửi THÀNH CÔNG! Hãy F5 trình duyệt Firebase.");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Dữ liệu đã hiện trên Firebase Console!"),
          ),
        );
      }
    } catch (e) {
      print("LỖI CỤ THỂ: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Lỗi gửi dữ liệu: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.blue),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Profile", style: TextStyle(color: Colors.blue)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage('https://i.pravatar.cc/300'),
              ),
            ),
            const SizedBox(height: 30),
            _buildTextField("Name", "Melissa Peters"),
            const SizedBox(height: 15),
            _buildTextField("Email", "melpeters@gmail.com"),
            const SizedBox(height: 15),
            _buildTextField("Date of Birth", "23/01/1995", isDropdown: true),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: () async {
                  await _sendDataToFirebase(
                    context,
                  ); // Gửi dữ liệu lên Firebase
                },
                child: const Text(
                  "Save Data to Firebase",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    String value, {
    bool isDropdown = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        TextFormField(
          initialValue: value,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            suffixIcon: isDropdown
                ? const Icon(Icons.keyboard_arrow_down)
                : null,
          ),
        ),
      ],
    );
  }
}
