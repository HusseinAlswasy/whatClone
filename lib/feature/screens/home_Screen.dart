import 'package:flutter/material.dart';
import 'package:whacl/feature/screens/call_Screen.dart';
import 'package:whacl/feature/screens/chats_screen.dart';
import 'package:whacl/feature/screens/communities_screen.dart';
import 'package:whacl/feature/screens/status_Screen.dart';
import 'package:whacl/feature/widgets/appB_whatClo.dart';


class HomeScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const HomeScreen({required this.toggleTheme, required this.isDarkMode});

  @override
  // ignore: library_private_types_in_public_api
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;
    
    return Scaffold(
      appBar: appBarWatClo(isDark: isDark, toggleTheme: widget.toggleTheme, currentIndex: _currentIndex),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          ChatsScreen(isDarkMode: widget.isDarkMode),
          StatusScreen(isDarkMode: widget.isDarkMode),
          CommunitiesScreen(isDarkMode: widget.isDarkMode),
          CallsScreen(isDarkMode: widget.isDarkMode),
        ],
      ),
        bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: isDark ? Color(0xFF1F2C34) : Colors.white,
        selectedItemColor: Color(0xFF25D366),
        unselectedItemColor: isDark ? Colors.grey[400] : Colors.grey[600],
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
      icon: Icon(Icons.radio_button_unchecked), 
            label: 'Status',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Communities',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            label: 'Calls',
          ),
        ],
      ),
      floatingActionButton: _currentIndex == 0 
        ? FloatingActionButton(
            onPressed: () {},
            backgroundColor: Color(0xFF25D366),
            child: Icon(Icons.chat, color: Colors.white),
          )
        : _currentIndex == 1 
          ? FloatingActionButton(
              onPressed: () {},
              backgroundColor: Color(0xFF25D366),
              child: Icon(Icons.camera_alt, color: Colors.white),
            )
          : _currentIndex == 2
            ? FloatingActionButton(
                onPressed: () {},
                backgroundColor: Color(0xFF25D366),
                child: Icon(Icons.people, color: Colors.white),
              )
            : _currentIndex == 3
              ? FloatingActionButton(
                  onPressed: () {},
                  backgroundColor: Color(0xFF25D366),
                  child: Icon(Icons.add_call, color: Colors.white),
                )
              : null,
    );
  }
}
