import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: LoginIntegrationScreen()));
}

class LoginIntegrationScreen extends StatefulWidget {
  const LoginIntegrationScreen({super.key});

  @override
  State<LoginIntegrationScreen> createState() => _LoginIntegrationScreenState();
}

class _LoginIntegrationScreenState extends State<LoginIntegrationScreen> {
  final TextEditingController _nameController = TextEditingController();
  String? _greeting;

  void _submit() {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    setState(() {
      _greeting = 'Привет, $name!';
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('17.4 Integration тестирование')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              key: const Key('name_field'),
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Имя пользователя',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              key: const Key('submit_btn'),
              onPressed: _submit,
              child: const Text('Войти'),
            ),
            const SizedBox(height: 20),
            if (_greeting != null)
              Text(
                _greeting!,
                key: const Key('greeting_text'),
                style: const TextStyle(fontSize: 20),
              ),
          ],
        ),
      ),
    );
  }
}