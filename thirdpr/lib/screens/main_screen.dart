import 'package:flutter/material.dart';
import '../screens/widgets/home_widget.dart';
import '../screens/widgets/profile_widget.dart';
import '../screens/widgets/settings_widget.dart';
import '../screens/widgets/info_widget.dart';
import '../screens/widgets/bonus_widget.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentScreen = 0;

  void _changeScreen(int screenNumber) {
    setState(() {
      _currentScreen = screenNumber;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Practical Work 3'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _getCurrentScreen(),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavButton(0, Icons.home, 'Home'),
            _buildNavButton(1, Icons.person, 'Profile'),
            _buildNavButton(2, Icons.settings, 'Settings'),
            _buildNavButton(3, Icons.info, 'Info'),
            _buildNavButton(4, Icons.star, 'Bonus'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(int screenNumber, IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: _currentScreen == screenNumber ? Colors.blue : Colors.grey[300],
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: IconButton(
            onPressed: () => _changeScreen(screenNumber),
            icon: Icon(icon),
            color: _currentScreen == screenNumber ? Colors.white : Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: _currentScreen == screenNumber ? Colors.blue : Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _getCurrentScreen() {
    switch (_currentScreen) {
      case 0:
        return const HomeWidget();
      case 1:
        return const ProfileWidget();
      case 2:
        return const SettingsWidget();
      case 3:
        return const InfoWidget();
      case 4:
        return const BonusWidget();
      default:
        return const HomeWidget();
    }
  }
}