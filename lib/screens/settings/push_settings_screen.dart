import 'package:flutter/material.dart';

/// М-04: настройки push (макет).
class PushSettingsScreen extends StatefulWidget {
  const PushSettingsScreen({super.key});

  @override
  State<PushSettingsScreen> createState() => _PushSettingsScreenState();
}

class _PushSettingsScreenState extends State<PushSettingsScreen> {
  bool _orderStatus = true;
  bool _marketing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Уведомления')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Статус заказа'),
            subtitle: const Text('Готовность, отправление, доставка'),
            value: _orderStatus,
            onChanged: (v) => setState(() => _orderStatus = v),
          ),
          SwitchListTile(
            title: const Text('Акции и новости'),
            subtitle: const Text('Маркетинговые — только с согласия'),
            value: _marketing,
            onChanged: (v) => setState(() => _marketing = v),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Прототип: переключатели не сохраняются. Реальные push — после интеграции FCM/APNs.',
              style: TextStyle(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
