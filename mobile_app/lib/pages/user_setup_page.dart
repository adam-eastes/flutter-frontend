import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:hive/hive.dart';

class UserSetupPage extends StatefulWidget {
  @override
  _UserSetupPageState createState() => _UserSetupPageState();
}

class _UserSetupPageState extends State<UserSetupPage> {
  final TextEditingController _nameController = TextEditingController();

  void _saveUser() async {
  final name = _nameController.text.trim();
  if (name.isEmpty) return;

  final box = Hive.box('userBox');

  final url = Uri.parse('http://192.168.1.200:8000/users/'); // Replace with your backend IP

  try {
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"name": name, "email": null}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final userId = data['id'];
      print('✅ User created: $data');
      await box.put('username', name);
      await box.put('user_id', userId);

      Navigator.pushReplacementNamed(context, '/home');
    } else {
      print('❌ API Error: ${response.statusCode}');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save user. Please try again.')),
      );
    }
  } catch (e) {
    print('❌ Exception: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Connection error: $e')),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Set Up User')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(labelText: 'Enter your name'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveUser,
              child: Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
