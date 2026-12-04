import 'package:flutter/material.dart';

class MainNavigationScreen extends StatefulWidget {
    const MainNavigationScreen({super.key});

    @override
    State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
    int _selectedIndex = 0;
    final List<Widget> _screens = [
        const JobSearchScreen(),
    ];

    void _onItemTapped(int index) {
        setState(() {
            _selectedIndex = index;
        });
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            body: _screens[_selectedIndex],
            bottomNavigationBar: BottomNavigationBar(
                selectedItemColor: Colors.green,
                unselectedItemColor: Colors.red,
                currentIndex: _selectedIndex,
                onTap: _onItemTapped,
                items: const [
                    BottomNavigationBarItem(
                        icon: Icon(Icons.business_center_outlined),
                        label: 'Job Search',
                    ),
                ],
            ),
        );
    }
}