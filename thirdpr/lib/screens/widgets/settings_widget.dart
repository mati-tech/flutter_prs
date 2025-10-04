import 'package:flutter/material.dart';

class SettingsWidget extends StatelessWidget {
  const SettingsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Настройки',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 20),

        Column(
          children: [
            _buildSettingItem('Уведомления', Icons.notifications),
            const SizedBox(height: 10),
            _buildSettingItem('Безопасность', Icons.security),
            const SizedBox(height: 10),
            _buildSettingItem('Язык', Icons.language),
            const SizedBox(height: 10),
            _buildSettingItem('Тема', Icons.color_lens),
          ],
        ),

        const SizedBox(height: 30),

        Center(
          child: ElevatedButton(
            onPressed: () {},
            child: const Text('Сохранить настройки'),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingItem(String title, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 15),
          Text(title, style: const TextStyle(fontSize: 16)),
          const Spacer(),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Изменить'),
          ),
        ],
      ),
    );
  }
}