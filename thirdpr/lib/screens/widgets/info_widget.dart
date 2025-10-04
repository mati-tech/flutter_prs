import 'package:flutter/material.dart';

class InfoWidget extends StatelessWidget {
  const InfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Информация',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.orange[50],
            borderRadius: BorderRadius.circular(10.0),
            border: Border.all(color: Colors.orange),
          ),
          child: const Column(
            children: [
              Text(
                'Практическая работа №3',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text('Разработка кроссплатформенных мобильных приложений'),
              SizedBox(height: 10),
              Text('Тема: Основные виджеты Flutter'),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(16.0),
          child: const Column(
            children: [
              Row(
                children: [
                  Icon(Icons.check, color: Colors.green),
                  SizedBox(width: 10),
                  Text('Text - для отображения текста'),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.check, color: Colors.green),
                  SizedBox(width: 10),
                  Text('Button - для интерактивных элементов'),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.check, color: Colors.green),
                  SizedBox(width: 10),
                  Text('Column - вертикальное расположение'),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.check, color: Colors.green),
                  SizedBox(width: 10),
                  Text('Row - горизонтальное расположение'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}