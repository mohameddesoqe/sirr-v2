import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/chat_model.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatModel> chats = [
    ChatModel(
      id: '1',
      name: 'محمد عبدالله',
      lastMessage: 'السلام عليكم، أحتاج إلى تقرير الأداء الشهري لفريق العمل في قسمك في أقرب وقت ممكن، وذلك لمراجعته ورفع التوصيات للإدارة العليا',
      time: '16:14',
      avatarUrl: 'http://localhost:3845/assets/fcf02932dfc1c918afbaffc28ff34d98ad8f98e7.png',
      unreadCount: 5,
      isPinned: true,
      isMentioned: true,
    ),
    ChatModel(
      id: '2',
      name: 'فاطمة سعود فهد',
      lastMessage: 'فاطمة تقوم بالكتابة ...',
      time: '19:45',
      avatarUrl: 'http://localhost:3845/assets/2ae7b3c952c71bef3f77bc858094192951bbaeea.png',
      unreadCount: 1,
      isTyping: true,
      isBusiness: true,
    ),
    ChatModel(
      id: '3',
      name: 'سعود عبدالعزيز راشد',
      lastMessage: 'صورة',
      time: '19:42',
      avatarUrl: 'http://localhost:3845/assets/1fef0e14c15fc12173c480ad75bddf8b29ab5cf2.png',
      messageType: MessageType.image,
      messageStatus: MessageStatus.delivered,
    ),
    ChatModel(
      id: '4',
      name: 'نورة وليد سامي',
      lastMessage: 'لقد حذفت هذه الرسالة.',
      time: '08:57',
      avatarUrl: 'http://localhost:3845/assets/f3539ce2aa4c010e9d3cafaba15b009b4f3ad36c.png',
      hasDisappearingMessages: true,
      messageType: MessageType.text,
    ),
    ChatModel(
      id: '5',
      name: 'جروب شؤون الموظفين',
      lastMessage: 'نود إعلامكم بأنه سيتم تحديث نظام البريد الإلكتروني الداخلي يوم الخميس القادم من الساعة 8 مساءً إلى 12 منتصف الليل',
      time: '16:15',
      avatarUrl: 'http://localhost:3845/assets/2e89a4fb80a93a9da8ccfc6aee3b3d47d2a3e944.png',
    ),
    ChatModel(
      id: '6',
      name: 'مشروع التميز لاستثمار',
      lastMessage: '0:25',
      time: '16:15',
      avatarUrl: 'http://localhost:3845/assets/483f3dfa5d3e1763c6f51781537eced41c2eeefa.png',
      messageType: MessageType.voice,
      messageStatus: MessageStatus.delivered,
    ),
    ChatModel(
      id: '7',
      name: 'بندر عبد المجيد',
      lastMessage: 'الموقع',
      time: '16:15',
      avatarUrl: 'http://localhost:3845/assets/fcf02932dfc1c918afbaffc28ff34d98ad8f98e7.png',
      isMentioned: true,
      messageType: MessageType.location,
    ),
  ];

  final List<UserModel> stories = [
    UserModel(
      id: '1',
      name: 'بندر',
      avatarUrl: 'http://localhost:3845/assets/fcf02932dfc1c918afbaffc28ff34d98ad8f98e7.png',
      hasStory: true,
    ),
    UserModel(
      id: '2',
      name: 'سعود',
      avatarUrl: 'http://localhost:3845/assets/2ae7b3c952c71bef3f77bc858094192951bbaeea.png',
    ),
    UserModel(
      id: '3',
      name: 'فاطمة',
      avatarUrl: 'http://localhost:3845/assets/1fef0e14c15fc12173c480ad75bddf8b29ab5cf2.png',
    ),
    UserModel(
      id: '4',
      name: 'نورة',
      avatarUrl: 'http://localhost:3845/assets/f3539ce2aa4c010e9d3cafaba15b009b4f3ad36c.png',
      hasUpdates: true,
      hasDisappearingMessages: true,
    ),
    UserModel(
      id: '5',
      name: 'محمد',
      avatarUrl: 'http://localhost:3845/assets/fcf02932dfc1c918afbaffc28ff34d98ad8f98e7.png',
      hasUpdates: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Status Bar
            Container(
              height: 44,
              color: const Color(0xFFF7F7F7),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '9:41',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 68,
                        height: 14,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.signal_cellular_4_bar, size: 14),
                            Icon(Icons.wifi, size: 14),
                            Icon(Icons.battery_full, size: 14),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Header
            _buildHeader(),
            
            // Stories Section
            _buildStoriesSection(),
            
            // Filter Chips
            _buildFilterChips(),
            
            // Chat List
            Expanded(
              child: _buildChatList(),
            ),
            
            // Bottom Navigation
            _buildBottomNavigation(),
            
            // Home Indicator
            _buildHomeIndicator(),
          ],
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 56,
      color: const Color(0xFFF7F7F7),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFEDEDED), width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          // Left buttons
          Row(
            children: [
              _buildHeaderButton(Icons.menu, const Color(0xFF535862)),
              const SizedBox(width: 8),
              _buildHeaderButton(Icons.search, const Color(0xFF3656A7)),
              const SizedBox(width: 8),
              _buildHeaderButton(Icons.more_vert, const Color(0xFF3656A7)),
            ],
          ),
          
          const Spacer(),
          
          // Logo
          Row(
            children: [
              Container(
                width: 29,
                height: 35.5,
                child: Image.network(
                  'http://localhost:3845/assets/241eb49621db1265bec07254a8cb53785a7ff2f8.svg',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 28),
              const Text(
                'سر\nSirr',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3656A7),
                ),
                textAlign: TextAlign.right,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderButton(IconData icon, Color color) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      child: IconButton(
        icon: Icon(icon, size: 20, color: color),
        onPressed: () {},
        padding: EdgeInsets.zero,
      ),
    );
  }

  Widget _buildStoriesSection() {
    return Container(
      height: 100,
      color: const Color(0xFFF7F7F7),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFEDEDED), width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: stories.length + 1, // +1 for "My Story"
              itemBuilder: (context, index) {
                if (index == stories.length) {
                  return _buildMyStoryItem();
                }
                return _buildStoryItem(stories[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryItem(UserModel user) {
    return Container(
      width: 54,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: user.hasStory || user.hasUpdates
                      ? Border.all(color: const Color(0xFF3656A7), width: 2)
                      : Border.all(color: const Color(0xFF0A0A0A).withOpacity(0.1), width: 0.33),
                ),
                child: ClipOval(
                  child: Image.network(
                    user.avatarUrl,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              if (user.hasDisappearingMessages)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.timer,
                      size: 12,
                      color: Color(0xFF3656A7),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            user.name,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF838383),
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildMyStoryItem() {
    return Container(
      width: 54,
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF0A0A0A).withOpacity(0.1), width: 0.33),
                ),
                child: ClipOval(
                  child: Image.network(
                    'http://localhost:3845/assets/2e89a4fb80a93a9da8ccfc6aee3b3d47d2a3e944.png',
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: Color(0xFF3656A7),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add,
                    size: 12,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'قصصي',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF838383),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    final filters = ['الكل', 'غير مقروء 2', 'رسائل مجدولة 3', 'المفضلة 1', 'أرشيف', 'مجموعات'];
    
    return Container(
      height: 58,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Add filter button
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFF4F4F4),
              borderRadius: BorderRadius.circular(19),
            ),
            child: const Icon(
              Icons.add,
              size: 24,
              color: Color(0xFF767779),
            ),
          ),
          const SizedBox(width: 8),
          
          // Filter chips
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              itemBuilder: (context, index) {
                final isSelected = index == 0; // "الكل" is selected
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  height: 34,
                  decoration: BoxDecoration(
                    color: isSelected 
                        ? const Color(0xFF3656A7).withOpacity(0.1)
                        : const Color(0xFFF4F4F4),
                    borderRadius: BorderRadius.circular(19),
                  ),
                  child: Center(
                    child: Text(
                      filters[index],
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: isSelected 
                            ? const Color(0xFF3656A7)
                            : const Color(0xFF767779),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatList() {
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, index) {
        return _buildChatItem(chats[index]);
      },
    );
  }

  Widget _buildChatItem(ChatModel chat) {
    return Container(
      height: 77.33,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFF000000).withOpacity(0.2), width: 0.3),
        ),
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 56,
            height: 56,
            margin: const EdgeInsets.only(top: 2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF0A0A0A).withOpacity(0.1), width: 0.33),
            ),
            child: ClipOval(
              child: Image.network(
                chat.avatarUrl,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
              ),
            ),
          ),
          
          const SizedBox(width: 12),
          
          // Chat content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Name and time row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Time and badges
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          chat.time,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF767779),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            if (chat.unreadCount > 0)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF3656A7),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  chat.unreadCount.toString(),
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            if (chat.isPinned) ...[
                              const SizedBox(width: 6),
                              const Icon(
                                Icons.push_pin,
                                size: 16,
                                color: Color(0xFF177FFE),
                              ),
                            ],
                            if (chat.isMentioned) ...[
                              const SizedBox(width: 6),
                              const Text(
                                '@',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FontStyle.italic,
                                  color: Color(0xFF177FFE),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                    
                    // Name
                    Expanded(
                      child: Row(
                        children: [
                          if (chat.isBusiness)
                            Container(
                              width: 15,
                              height: 15,
                              margin: const EdgeInsets.only(left: 3),
                              decoration: const BoxDecoration(
                                color: Color(0xFF177FFE),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check,
                                size: 8,
                                color: Colors.white,
                              ),
                            ),
                          Expanded(
                            child: Text(
                              chat.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF0A0A0A),
                              ),
                              textAlign: TextAlign.right,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 4),
                
                // Last message
                Row(
                  children: [
                    if (chat.messageType != null) ...[
                      _getMessageTypeIcon(chat.messageType!),
                      const SizedBox(width: 1.5),
                    ],
                    if (chat.messageStatus != null) ...[
                      _getMessageStatusIcon(chat.messageStatus!),
                      const SizedBox(width: 1.5),
                    ],
                    Expanded(
                      child: Text(
                        chat.lastMessage,
                        style: TextStyle(
                          fontSize: 14,
                          color: const Color(0xFF767779),
                          fontStyle: chat.isTyping ? FontStyle.italic : FontStyle.normal,
                        ),
                        textAlign: TextAlign.right,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _getMessageTypeIcon(MessageType type) {
    switch (type) {
      case MessageType.image:
        return const Icon(Icons.image, size: 16, color: Color(0xFF767779));
      case MessageType.voice:
        return const Icon(Icons.mic, size: 16, color: Color(0xFF767779));
      case MessageType.location:
        return const Icon(Icons.location_on, size: 16, color: Color(0xFF767779));
      case MessageType.video:
        return const Icon(Icons.videocam, size: 16, color: Color(0xFF767779));
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _getMessageStatusIcon(MessageStatus status) {
    switch (status) {
      case MessageStatus.sent:
        return const Icon(Icons.check, size: 16, color: Color(0xFF767779));
      case MessageStatus.delivered:
        return const Icon(Icons.done_all, size: 16, color: Color(0xFF767779));
      case MessageStatus.read:
        return const Icon(Icons.done_all, size: 16, color: Color(0xFF177FFE));
    }
  }

  Widget _buildBottomNavigation() {
    return Container(
      height: 74,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFF7F7FA),
            offset: Offset(0, -4),
            blurRadius: 12,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildNavItem(Icons.settings, 'الاعدادات', false),
          ),
          Expanded(
            child: _buildNavItem(Icons.update, 'التحديثات', false),
          ),
          Expanded(
            child: _buildNavItem(Icons.chat_bubble_outline, 'المحادثات', true),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 36,
            decoration: isSelected
                ? BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3656A7), Color(0xFF2C3D72)],
                    ),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: const Color(0xFF3656A7), width: 1),
                  )
                : null,
            child: Icon(
              icon,
              size: 24,
              color: isSelected ? Colors.white : const Color(0xFFA4A7AE),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: isSelected ? const Color(0xFF3656A7) : const Color(0xFFA4A7AE),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeIndicator() {
    return Container(
      height: 15,
      padding: const EdgeInsets.symmetric(horizontal: 147, vertical: 6),
      child: Container(
        width: 66,
        height: 2,
        decoration: BoxDecoration(
          color: const Color(0xFFD0D5DD),
          borderRadius: BorderRadius.circular(1),
        ),
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return Positioned(
      left: 16,
      bottom: 149, // Above bottom navigation
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          gradient: const LinearGradient(
            colors: [Color(0xFF3656A7), Color(0xFF2C3D72)],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF1051BD).withOpacity(0.42),
              blurRadius: 5.5,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 20,
        ),
      ),
    );
  }
}
