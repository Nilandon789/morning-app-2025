import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = false;
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SwitchListTile(
          title: const Text('ໂໝດມືດ'),
          value: darkMode,
          onChanged: (value) => setState(() => darkMode = value),
        ),
        SwitchListTile(
          title: const Text('ເປິດການແຈ້ງເຕືອນ'),
          value: notifications,
          onChanged: (value) => setState(() => notifications = value),
        ),
        ListTile(
          leading: const Icon(Icons.language),
          title: const Text('ພາສາ'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {},
        ),
      ],
    );
  }
}
