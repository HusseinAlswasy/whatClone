
import 'package:flutter/material.dart';

class CallsScreen extends StatelessWidget {
  final bool isDarkMode;

  CallsScreen({required this.isDarkMode});

  final List<CallItem> calls = [
    CallItem(
      name: 'Ahmed Mohamed',
      time: 'Today, 3:45 PM',
      type: CallType.incoming,
      isVideo: false,
    ),
    CallItem(
      name: 'Sara Ahmed',
      time: 'Yesterday, 7:20 PM',
      type: CallType.outgoing,
      isVideo: true,
    ),
    CallItem(
      name: 'Mohamed Ali',
      time: 'Yesterday, 2:15 PM',
      type: CallType.missed,
      isVideo: false,
    ),
    CallItem(
      name: 'Fatima Hassan',
      time: '8/12/2025, 9:30 AM',
      type: CallType.incoming,
      isVideo: true,
    ),
    CallItem(
      name: 'Omar Khaled',
      time: '8/11/2025, 6:45 PM',
      type: CallType.outgoing,
      isVideo: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: calls.length,
      itemBuilder: (context, index) {
        return CallTile(call: calls[index], isDarkMode: isDarkMode);
      },
    );
  }
}

enum CallType { incoming, outgoing, missed }

class CallItem {
  final String name;
  final String time;
  final CallType type;
  final bool isVideo;

  CallItem({
    required this.name,
    required this.time,
    required this.type,
    required this.isVideo,
  });
}

class CallTile extends StatelessWidget {
  final CallItem call;
  final bool isDarkMode;

  CallTile({required this.call, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: _getAvatarColor(call.name),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Center(
          child: Text(
            call.name[0],
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
      title: Text(
        call.name,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: call.type == CallType.missed
            ? Colors.red
            : (isDarkMode ? Colors.white : Colors.black87),
        ),
      ),
      subtitle: Row(
        children: [
          Icon(
            call.type == CallType.incoming
              ? Icons.call_received
              : call.type == CallType.outgoing
                ? Icons.call_made
                : Icons.call_received,
            size: 16,
            color: call.type == CallType.missed
              ? Colors.red
              : (call.type == CallType.incoming
                  ? Colors.green
                  : (isDarkMode ? Colors.grey[400] : Colors.grey[600])),
          ),
          SizedBox(width: 4),
          Text(
            call.time,
            style: TextStyle(
              color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        ],
      ),
      trailing: IconButton(
        icon: Icon(
          call.isVideo ? Icons.videocam : Icons.call,
          color: Color(0xFF25D366),
        ),
        onPressed: () {},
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
    ];
    return colors[name.hashCode % colors.length];
  }
}