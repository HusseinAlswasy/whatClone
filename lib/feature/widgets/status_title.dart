

import 'package:flutter/material.dart';

class StatusTile extends StatelessWidget {
  final String name;
  final String time;
  final bool isDarkMode;

  StatusTile({
    required this.name,
    required this.time,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF25D366), Color(0xFF128C7E)],
          ),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Container(
          margin: EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: isDarkMode ? Color(0xFF0B141A) : Colors.white,
            borderRadius: BorderRadius.circular(23),
          ),
          child: Container(
            margin: EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: _getAvatarColor(name),
              borderRadius: BorderRadius.circular(21),
            ),
            child: Center(
              child: Text(
                name[0],
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
      title: Text(
        name,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: isDarkMode ? Colors.white : Colors.black87,
        ),
      ),
      subtitle: Text(
        time,
        style: TextStyle(
          color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
        ),
      ),
    );
  }

  Color _getAvatarColor(String name) {
    final colors = [
      Color(0xFF7C4DFF),
      Color(0xFF536DFE),
      Color(0xFF40C4FF),
      Color(0xFF18FFFF),
    ];
    return colors[name.hashCode % colors.length];
  }
}
