

import 'package:flutter/material.dart';
import 'package:whacl/feature/widgets/message_Bubble.dart';

class ChatScreen extends StatefulWidget {
  final String contactName;
  final bool isDarkMode;

  ChatScreen({required this.contactName, required this.isDarkMode});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with TickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  final List<Message> _messages = [
    Message(
      text: 'Hello! How are you?',
      isMe: false,
      time: '2:15 PM',
    ),
    Message(
      text: 'Hi there, I\'m doing great, thanks!',
      isMe: true,
      time: '2:16 PM',
      status: MessageStatus.read,
    ),
    Message(
      text: 'Can we discuss the project?',
      isMe: false,
      time: '2:18 PM',
    ),
    Message(
      text: 'Of course, I\'m available now',
      isMe: true,
      time: '2:20 PM',
      status: MessageStatus.delivered,
    ),
  ];
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;
    
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: _getAvatarColor(widget.contactName),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  widget.contactName[0],
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.contactName,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    'Online',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.videocam),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.call),
            onPressed: () {},
          ),
          PopupMenuButton(
            icon: Icon(Icons.more_vert),
            itemBuilder: (context) => [
              PopupMenuItem(child: Text('View Contact')),
              PopupMenuItem(child: Text('Media, Links, and Docs')),
              PopupMenuItem(child: Text('Search')),
              PopupMenuItem(child: Text('Mute Notifications')),
            ],
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          color: isDark ? Color(0xFF0B141A) : Color(0xFFE5DDD5),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(8),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  return MessageBubble(
                    message: _messages[index],
                    isDarkMode: isDark,
                  );
                },
              ),
            ),
            
            _buildMessageInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    final isDark = widget.isDarkMode;
    
    return Container(
      padding: EdgeInsets.all(8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: isDark ? Color(0xFF1F2C34) : Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.sentiment_satisfied_alt,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                    onPressed: () {},
                  ),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: 'Type a message',
                        hintStyle: TextStyle(
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                        ),
                        border: InputBorder.none,
                      ),
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.attach_file,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.camera_alt,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
          
          SizedBox(width: 8),
          
          FloatingActionButton(
            mini: true,
            onPressed: () {
              if (_messageController.text.isNotEmpty) {
                setState(() {
                  _messages.add(
                    Message(
                      text: _messageController.text,
                      isMe: true,
                      time: '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
                      status: MessageStatus.sent,
                    ),
                  );
                  _messageController.clear();
                });
                
                _animationController.forward().then((_) {
                  _animationController.reset();
                });
              }
            },
            backgroundColor: Color(0xFF25D366),
            child: Icon(
              _messageController.text.isEmpty ? Icons.mic : Icons.send,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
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

enum MessageStatus { sent, delivered, read }

class Message {
  final String text;
  final bool isMe;
  final String time;
  final MessageStatus? status;

  Message({
    required this.text,
    required this.isMe,
    required this.time,
    this.status,
  });
}
