import 'package:flutter/material.dart';

class CommunityTile extends StatelessWidget {
  final String name;
  final String members;
  final bool isDarkMode;

  CommunityTile({
    required this.name,
    required this.members,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: _getAvatarColor(name),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Center(
          child: Text(
            name[0],
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w500,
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
        members,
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