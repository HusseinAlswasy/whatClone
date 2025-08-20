
import 'package:flutter/material.dart';
import 'package:whacl/feature/models/chat_Model.dart';
import 'package:whacl/feature/screens/chat_screen_details.dart';


class ChatTile extends StatelessWidget {
  final ChatItem chat;
  final bool isDarkMode;

  ChatTile({required this.chat, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatScreen(
              contactName: chat.name,
              isDarkMode: isDarkMode,
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: _getAvatarColor(chat.name),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Center(
                child: chat.avatar.startsWith('http') 
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Image.network(chat.avatar, fit: BoxFit.cover),
                    )
                  : Text(
                      chat.avatar,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: chat.avatar.length == 1 ? 20 : 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
              ),
            ),
            
            SizedBox(width: 12),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          chat.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode ? Colors.white : Colors.black87,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        chat.time,
                        style: TextStyle(
                          fontSize: 12,
                          color: chat.unreadCount > 0 
                            ? Color(0xFF25D366)
                            : (isDarkMode ? Colors.grey[400] : Colors.grey[600]),
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 4),
                  
                  Row(
                    children: [
                      if (chat.hasCheckmark) ...[
                        Icon(
                          Icons.done_all,
                          size: 16,
                          color: Color(0xFF4FC3F7),
                        ),
                        SizedBox(width: 4),
                      ],
                      Expanded(
                        child: Text(
                          chat.message,
                          style: TextStyle(
                            fontSize: 14,
                            color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (chat.isPinned) ...[
                        SizedBox(width: 4),
                        Icon(
                          Icons.push_pin,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            
            if (chat.unreadCount > 0) 
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Color(0xFF25D366),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  chat.unreadCount.toString(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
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
      Color(0xFF64FFDA),
      Color(0xFF69F0AE),
      Color(0xFFB2FF59),
      Color(0xFFEEFF41),
      Color(0xFFFFD740),
      Color(0xFFFFAB40),
      Color(0xFFFF6E40),
      Color(0xFFFF5722),
    ];
    return colors[name.hashCode % colors.length];
  }
}
