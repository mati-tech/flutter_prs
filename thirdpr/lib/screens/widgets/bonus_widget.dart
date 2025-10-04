import 'package:flutter/material.dart';

class BonusWidget extends StatelessWidget {
  const BonusWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Дополнительный виджет',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 20),

        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildBonusItem('A', Colors.red),
                _buildBonusItem('B', Colors.green),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildBonusItem('C', Colors.blue),
                _buildBonusItem('D', Colors.orange),
              ],
            ),
          ],
        ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(16.0),
          child: const Column(
            children: [
              Text('Демонстрация компоновки виджетов'),
              SizedBox(height: 15),
              ElevatedButton(
                onPressed: null,
                child: Text('Основная кнопка'),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: null,
                child: Text('Вторичная кнопка'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBonusItem(String letter, Color color) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: color),
      ),
      child: Text(
        letter,
        style: TextStyle(fontSize: 24, color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}