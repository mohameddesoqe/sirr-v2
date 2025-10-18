class ChatModel {
  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final String avatarUrl;
  final int unreadCount;
  final bool isPinned;
  final bool isMentioned;
  final bool isTyping;
  final bool isBusiness;
  final bool hasDisappearingMessages;
  final MessageType? messageType;
  final MessageStatus? messageStatus;

  ChatModel({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.avatarUrl,
    this.unreadCount = 0,
    this.isPinned = false,
    this.isMentioned = false,
    this.isTyping = false,
    this.isBusiness = false,
    this.hasDisappearingMessages = false,
    this.messageType,
    this.messageStatus,
  });
}

class UserModel {
  final String id;
  final String name;
  final String avatarUrl;
  final bool hasStory;
  final bool hasUpdates;

  UserModel({
    required this.id,
    required this.name,
    required this.avatarUrl,
    this.hasStory = false,
    this.hasUpdates = false,
  });
}

enum MessageType {
  text,
  image,
  voice,
  location,
  video,
}

enum MessageStatus {
  sent,
  delivered,
  read,
}
