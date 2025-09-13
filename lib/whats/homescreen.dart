import 'package:flutter/material.dart';
import 'package:whatsapp/whats/chatsPage.dart';
import 'package:whatsapp/whats/callsPage.dart';
import 'package:whatsapp/whats/communityPage.dart';
import 'package:whatsapp/whats/settingsPage.dart';
import 'package:whatsapp/whats/updatesPage.dart';


class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int _selectedIndex = 3;

  List<Widget> screens = [
    Updatespage(),
    Callspage(),
    Communitypage(),
    Chatspage(),
    Settingspage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121B22), // خلفية دارك
      body: Center(child: screens[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1F2C34).withOpacity(0.95), // شبه شفاف رمادي غامق
        selectedItemColor:Colors.white,
        unselectedItemColor: Colors.grey[400],
        selectedLabelStyle:  TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.normal,
          fontSize: 12,
        ),
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.update),
            label: "Updates",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            label: "Calls",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups),
            label: "Communities",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: "Chats",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }}
