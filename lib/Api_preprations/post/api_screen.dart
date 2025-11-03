import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'homescreen.dart';
import 'model.dart';

class ApiScreen extends StatefulWidget {
  const ApiScreen({super.key});

  @override
  State<ApiScreen> createState() => _ApiScreenState();
}

class _ApiScreenState extends State<ApiScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  Future<bool> loginUser() async {
    final response = await http.post(
      Uri.parse('https://falgunigajjar.artologyplus.com/BussinessDialouge/public/api/login'),
      body: {
        "email": emailController.text,
        "password": passwordController.text,
      },
    );

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      print(data); // to see API response in console

      if (data["status"] == true || data["success"] == true) {
        return true; // login success
      } else {
        return false; // login failed
      }
    } else {
      print("Server error: ${response.statusCode}");
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 250),
            TextFormField(
              controller: emailController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Email",
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Password",
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () async {
                bool success = await loginUser();

                if (success) {
                  Get.to(() => const Homescreen());
                } else {
                  print("Invalid email or password");
                }
              },
              child: const Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
