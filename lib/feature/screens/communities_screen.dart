
import 'package:flutter/material.dart';
import 'package:whacl/feature/widgets/community_title.dart';

class CommunitiesScreen extends StatelessWidget {
  final bool isDarkMode;

  CommunitiesScreen({required this.isDarkMode});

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
                  color: Color(0xFF25D366),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Icon(Icons.people, color: Colors.white, size: 28),
              ),
            ],
          ),
          title: Text(
            'New Community',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: isDarkMode ? Colors.white : Colors.black87,
            ),
          ),
          onTap: () {},
        ),
        
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Your Communities',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        ),
        
        for (int i = 0; i < 3; i++)
          CommunityTile(
            name: 'Community ${i + 1}',
            members: '${(i + 1) * 25} members',
            isDarkMode: isDarkMode,
          ),
      ],
    );
  }
}
