import 'package:flutter/material.dart';

class HomeWidget extends StatelessWidget {
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Добро пожаловать!',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.blue[50],
            borderRadius: BorderRadius.circular(10.0),
            border: Border.all(color: Colors.blue),
          ),
          child: const Column(
            children: [
              Text(
                'Главный экран',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text('Это демонстрация основных виджетов Flutter'),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () {},
              child: const Text('Кнопка 1'),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Кнопка 2'),
            ),
          ],
        ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(12.0),
          child: const Text(
            'Используемые виджеты: Text, Button, Column, Row, SizedBox, Padding, Container',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}