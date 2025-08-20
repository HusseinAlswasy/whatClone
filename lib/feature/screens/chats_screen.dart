import 'package:flutter/material.dart';
import 'package:whacl/feature/models/chat_Model.dart';
import 'package:whacl/feature/widgets/chat_Title.dart';

class ChatsScreen extends StatelessWidget {
  final bool isDarkMode;

  ChatsScreen({required this.isDarkMode});

  final List<ChatItem> chats = [
    ChatItem(
      name: 'ZYTRONiC',
      message: 'Hr: Congratulations! Your account has been successfully created.',
      time: '1:04 PM',
      avatar: '👥',
      unreadCount: 0,
    ),
    ChatItem(
      name: 'My Number (You)',
      message: 'https://aunedu-my.sharepoint.c...',
      time: '2025/8/15',
      avatar: 'H',
      isPinned: true,
      hasCheckmark: true,
    ),
    ChatItem(
      name: 'Tasks ✌️',
      message: 'You: Hello Dr. Safaa, I was...',
      time: 'Yesterday',
      avatar: '👥',
      unreadCount: 0,
      hasCheckmark: true,
    ),
    ChatItem(
      name: 'Randa❤️😶',
      message: 'You need to write code 005278-827',
      time: '2:10 PM',
      avatar: 'R',
      unreadCount: 0,
      hasCheckmark: true,
    ),
    ChatItem(
      name: 'Mohamed Mohamed Salama',
      message: '0:03 🎤',
      time: '2:01 PM',
      avatar: 'M',
      unreadCount: 2,
    ),
    ChatItem(
      name: 'Gowa Elmanhag Programming',
      message: 'Hayam: https://docs.google.com/...',
      time: '1:04 PM',
      avatar: '👥',
      unreadCount: 0,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isDarkMode ? Color(0xFF1F2C34) : Color(0xFFF0F2F5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search,
                  color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                ),
                SizedBox(width: 8),
                Text(
                  'Ask Meta AI or Search',
                  style: TextStyle(
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
        
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildFilterChip('All', true),
                    SizedBox(width: 8),
                    _buildFilterChip('Unread 43', false),
                    SizedBox(width: 8),
                    _buildFilterChip('Favorites', false),
                    SizedBox(width: 8),
                    _buildFilterChip('Groups 5', false),
                  ],
                ),
              ),
            ),
          ),
        ),
        
        SizedBox(height: 8),
        
        Expanded(
          child: ListView.builder(
            itemCount: chats.length,
            itemBuilder: (context, index) {
              return ChatTile(chat: chats[index], isDarkMode: isDarkMode);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChip(String text, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected 
          ? Color(0xFF25D366) 
          : (isDarkMode ? Color(0xFF1F2C34) : Color(0xFFF0F2F5)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected 
            ? Colors.white 
            : (isDarkMode ? Colors.white : Colors.black87),
          fontSize: 13,
        ),
      ),
    );
  }
}
