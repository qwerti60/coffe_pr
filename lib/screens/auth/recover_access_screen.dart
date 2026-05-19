import 'package:flutter/material.dart';

/// М-03: восстановление доступа (макет).
class RecoverAccessScreen extends StatefulWidget {
  const RecoverAccessScreen({super.key});

  @override
  State<RecoverAccessScreen> createState() => _RecoverAccessScreenState();
}

class _RecoverAccessScreenState extends State<RecoverAccessScreen> {
  final _contact = TextEditingController();

  @override
  void dispose() {
    _contact.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Восстановление доступа')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _contact,
              decoration: const InputDecoration(labelText: 'E-mail или телефон'),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Прототип: письмо не отправляется')),
                );
                Navigator.of(context).pop();
              },
              child: const Text('Отправить ссылку / код'),
            ),
          ],
        ),
      ),
    );
  }
}
