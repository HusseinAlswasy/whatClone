import 'package:flutter/material.dart';

class appBarWatClo extends StatelessWidget implements PreferredSizeWidget {
  const appBarWatClo({
    super.key,
    required this.isDark,
    required this.toggleTheme,
    required this.currentIndex,
    this.title = 'WhatsApp',
  });

  final bool isDark;
  final VoidCallback toggleTheme;
  final int currentIndex;
  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: isDark ? Color(0xFF0B141A) : Colors.white,
      elevation: 0,
      title: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: isDark ? Colors.white : Color(0xFF0B141A),
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(
            isDark ? Icons.light_mode : Icons.dark_mode,
            color: isDark ? Colors.white : Color(0xFF0B141A),
          ),
          onPressed: toggleTheme,
        ),
        if (currentIndex == 0) ...[
          IconButton(
            icon: Icon(
              Icons.camera_alt_outlined,
              color: isDark ? Colors.white : Color(0xFF0B141A),
            ),
            onPressed: () {},
          ),
        ],
        PopupMenuButton(
          icon: Icon(
            Icons.more_vert,
            color: isDark ? Colors.white : Color(0xFF0B141A),
          ),
          itemBuilder: (context) => [
            PopupMenuItem(child: Text('Settings')),
            PopupMenuItem(child: Text('New Group')),
            PopupMenuItem(child: Text('New Chat')),
            PopupMenuItem(child: Text('New Broadcast')),
          ],
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}