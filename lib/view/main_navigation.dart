import 'package:flutter/material.dart';
import 'job_journal_screen.dart';
import 'job_search_screen.dart';
import 'sound_screen.dart';
import '../main.dart';
import 'profile_sreen.dart';
import 'package:audioplayers/audioplayers.dart';

class MainNavigationScreen extends StatefulWidget {
    const MainNavigationScreen({super.key});

    @override
    State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
    int _selectedIndex = 0;
    final List<Widget> _screens = [
        const JobSearchScreen(),
        const JobJournalScreen(),
        const SoundScreen(),
        ProfileScreen(),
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
                    BottomNavigationBarItem(
                        icon: Icon(Icons.book_outlined),
                        label: 'Job Journal',
                    ),
                    BottomNavigationBarItem(
                        icon: Icon(Icons.volume_up_outlined),
                        label: 'Sound',
                    ),
                    BottomNavigationBarItem(
                        icon: Icon(Icons.person_outlined),
                        label: 'Profile',
                    ),
                ],
            ),
        );
    }
}