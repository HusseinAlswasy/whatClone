class ChatItem {
  final String name;
  final String message;
  final String time;
  final String avatar;
  final int unreadCount;
  final bool isPinned;
  final bool hasCheckmark;

  ChatItem({
    required this.name,
    required this.message,
    required this.time,
    required this.avatar,
    this.unreadCount = 0,
    this.isPinned = false,
    this.hasCheckmark = false,
  });
}