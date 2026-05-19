import 'package:flutter/material.dart';

import '../auth/login_screen.dart';
import '../auth/recover_access_screen.dart';
import '../auth/register_screen.dart';
import '../orders/orders_history_screen.dart';
import '../settings/push_settings_screen.dart';

/// М-05: профиль и переходы к связанным экранам.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Профиль')),
      body: ListView(
        children: [
          const SizedBox(height: 8),
          const ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Гость (прототип)'),
            subtitle: Text('Войдите, чтобы видеть историю заказов'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.login_rounded),
            title: const Text('Вход'),
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const LoginScreen())),
          ),
          ListTile(
            leading: const Icon(Icons.person_add_alt_1_outlined),
            title: const Text('Регистрация'),
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const RegisterScreen())),
          ),
          ListTile(
            leading: const Icon(Icons.lock_reset_rounded),
            title: const Text('Восстановление доступа'),
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const RecoverAccessScreen())),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.receipt_long_outlined),
            title: const Text('История заказов'),
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const OrdersHistoryScreen())),
          ),
          ListTile(
            leading: const Icon(Icons.notifications_active_outlined),
            title: const Text('Push-уведомления'),
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const PushSettingsScreen())),
          ),
        ],
      ),
    );
  }
}
