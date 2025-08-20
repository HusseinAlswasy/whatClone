

import 'package:flutter/material.dart';
import 'package:whacl/feature/widgets/status_title.dart';

class StatusScreen extends StatelessWidget {
  final bool isDarkMode;

  StatusScreen({required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: Stack(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Icon(Icons.person, color: Colors.grey[600]),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: Color(0xFF25D366),
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Icon(Icons.add, color: Colors.white, size: 12),
                ),
              ),
            ],
          ),
          title: Text(
            'My Status',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: isDarkMode ? Colors.white : Colors.black87,
            ),
          ),
          subtitle: Text(
            'Tap to add status update',
            style: TextStyle(
              color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        ),
        
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Recent Updates',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        ),
        
        // Recent updates (placeholder)
        for (int i = 0; i < 5; i++)
          StatusTile(
            name: 'Contact ${i + 1}',
            time: '${i + 1} min ago',
            isDarkMode: isDarkMode,
          ),
      ],
    );
  }
}
