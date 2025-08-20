

import 'package:flutter/material.dart';
import 'package:whacl/feature/screens/chat_screen_details.dart';

class MessageBubble extends StatelessWidget {
  final Message message;
  final bool isDarkMode;

  MessageBubble({required this.message, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 2, horizontal: 8),
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: message.isMe
            ? Color(0xFF25D366)
            : (isDarkMode ? Color(0xFF1F2C34) : Colors.white),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
            bottomLeft: Radius.circular(message.isMe ? 12 : 0),
            bottomRight: Radius.circular(message.isMe ? 0 : 12),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              message.text,
              style: TextStyle(
                color: message.isMe
                  ? Colors.white
                  : (isDarkMode ? Colors.white : Colors.black87),
                fontSize: 14,
              ),
            ),
            
            SizedBox(height: 4),
            
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message.time,
                  style: TextStyle(
                    fontSize: 11,
                    color: message.isMe
                      ? Colors.white70
                      : (isDarkMode ? Colors.grey[400] : Colors.grey[600]),
                  ),
                ),
                
                if (message.isMe && message.status != null) ...[
                  SizedBox(width: 4),
                  Icon(
                    message.status == MessageStatus.read
                      ? Icons.done_all
                      : message.status == MessageStatus.delivered
                        ? Icons.done_all
                        : Icons.done,
                    size: 14,
                    color: message.status == MessageStatus.read
                      ? Color(0xFF4FC3F7)
                      : Colors.white70,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
