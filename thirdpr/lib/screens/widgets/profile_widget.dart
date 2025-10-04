import 'package:flutter/material.dart';

class ProfileWidget extends StatelessWidget {
  const ProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Профиль студента',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.green[50],
            borderRadius: BorderRadius.circular(15.0),
            border: Border.all(color: Colors.green),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(30.0),
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 30),
              ),

              const SizedBox(width: 15),

              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Иван Иванов', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('Группа: CS-2023'),
                  Text('Студенческий ID: 12345'),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        const Column(
          children: [
            ElevatedButton(
              onPressed: null,
              child: Text('Редактировать профиль'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: null,
              child: Text('История активности'),
            ),
          ],
        ),
      ],
    );
  }
}