import '../../models/chat_message.dart';
import '../../models/chat_preview.dart';

class ChatMockData {
  static const String currentUserId = 'current_user_1';

  static List<ChatPreview> getMockConversations() {
    final now = DateTime.now();

    return [
      ChatPreview(
        conversationId: 'conv_1',
        userId: 'user_1',
        userName: 'Rahul Sharma',
        avatarUrl:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=150&q=80',
        lastMessage: 'Hey, are you coming to the Social Mixer event tomorrow?',
        lastMessageTime: now.subtract(const Duration(minutes: 2)),
        unreadCount: 3,
        isOnline: true,
        isTyping: false,
      ),
      ChatPreview(
        conversationId: 'conv_2',
        userId: 'user_2',
        userName: 'Priya Patel',
        avatarUrl:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=150&q=80',
        lastMessage: 'That place looks absolutely amazing! 📸✨',
        lastMessageTime: now.subtract(const Duration(minutes: 15)),
        unreadCount: 0,
        isOnline: true,
        isTyping: true,
      ),
      ChatPreview(
        conversationId: 'conv_3',
        userId: 'user_3',
        userName: 'Arjun Verma',
        avatarUrl:
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=150&q=80',
        lastMessage: 'Let\'s catch up over coffee around 10 AM.',
        lastMessageTime: now.subtract(const Duration(hours: 1)),
        unreadCount: 1,
        isOnline: false,
        isTyping: false,
      ),
      ChatPreview(
        conversationId: 'conv_4',
        userId: 'user_4',
        userName: 'Meena Kapoor',
        avatarUrl:
            'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=150&q=80',
        lastMessage: 'Thanks for sharing the artwork link!',
        lastMessageTime: now.subtract(const Duration(hours: 3)),
        unreadCount: 0,
        isOnline: false,
        isTyping: false,
      ),
      ChatPreview(
        conversationId: 'conv_5',
        userId: 'user_5',
        userName: 'David Miller',
        avatarUrl:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=150&q=80',
        lastMessage: 'Check out the new design mockups when you get a chance.',
        lastMessageTime: now.subtract(const Duration(hours: 5)),
        unreadCount: 2,
        isOnline: true,
        isTyping: false,
      ),
      ChatPreview(
        conversationId: 'conv_6',
        userId: 'user_6',
        userName: 'Sophia Chen',
        avatarUrl:
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=150&q=80',
        lastMessage: 'Great seeing you at the art gallery exhibition!',
        lastMessageTime: now.subtract(const Duration(days: 1)),
        unreadCount: 0,
        isOnline: false,
        isTyping: false,
      ),
      ChatPreview(
        conversationId: 'conv_7',
        userId: 'user_7',
        userName: 'Aarav Nair',
        avatarUrl:
            'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=150&q=80',
        lastMessage: 'Did you finish reading the book recommended by Maya?',
        lastMessageTime: now.subtract(const Duration(days: 2)),
        unreadCount: 0,
        isOnline: false,
        isTyping: false,
      ),
      ChatPreview(
        conversationId: 'conv_8',
        userId: 'user_8',
        userName: 'Emma Watson',
        avatarUrl:
            'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?auto=format&fit=crop&w=150&q=80',
        lastMessage: 'Have a wonderful weekend ahead!',
        lastMessageTime: now.subtract(const Duration(days: 3)),
        unreadCount: 0,
        isOnline: false,
        isTyping: false,
      ),
    ];
  }

  static Map<String, List<ChatMessage>> getMockMessageHistory() {
    final now = DateTime.now();

    return {
      'conv_1': [
        ChatMessage(
          messageId: 'm1_1',
          conversationId: 'conv_1',
          senderId: 'user_1',
          receiverId: currentUserId,
          message: 'Hey Alex! Hope you\'re having a great week.',
          createdAt: now.subtract(const Duration(minutes: 10)),
          isRead: true,
        ),
        ChatMessage(
          messageId: 'm1_2',
          conversationId: 'conv_1',
          senderId: currentUserId,
          receiverId: 'user_1',
          message: 'Hey Rahul! Yes, doing well. How about you?',
          createdAt: now.subtract(const Duration(minutes: 8)),
          isRead: true,
        ),
        ChatMessage(
          messageId: 'm1_3',
          conversationId: 'conv_1',
          senderId: 'user_1',
          receiverId: currentUserId,
          message: 'Doing great! Are you planning to attend the Lukmi Social Mixer?',
          createdAt: now.subtract(const Duration(minutes: 5)),
          isRead: false,
        ),
        ChatMessage(
          messageId: 'm1_4',
          conversationId: 'conv_1',
          senderId: 'user_1',
          receiverId: currentUserId,
          message: 'A bunch of us creators from the city are heading over together.',
          createdAt: now.subtract(const Duration(minutes: 3)),
          isRead: false,
        ),
        ChatMessage(
          messageId: 'm1_5',
          conversationId: 'conv_1',
          senderId: 'user_1',
          receiverId: currentUserId,
          message: 'Hey, are you coming to the Social Mixer event tomorrow?',
          createdAt: now.subtract(const Duration(minutes: 2)),
          isRead: false,
        ),
      ],
      'conv_2': [
        ChatMessage(
          messageId: 'm2_1',
          conversationId: 'conv_2',
          senderId: currentUserId,
          receiverId: 'user_2',
          message: 'Hi Priya! Just posted a new photo on my Lukmi profile.',
          createdAt: now.subtract(const Duration(minutes: 30)),
          isRead: true,
        ),
        ChatMessage(
          messageId: 'm2_2',
          conversationId: 'conv_2',
          senderId: 'user_2',
          receiverId: currentUserId,
          message: 'That place looks absolutely amazing! 📸✨',
          createdAt: now.subtract(const Duration(minutes: 15)),
          isRead: true,
        ),
      ],
      'conv_3': [
        ChatMessage(
          messageId: 'm3_1',
          conversationId: 'conv_3',
          senderId: 'user_3',
          receiverId: currentUserId,
          message: 'Hey, free for a quick call today?',
          createdAt: now.subtract(const Duration(hours: 2)),
          isRead: true,
        ),
        ChatMessage(
          messageId: 'm3_2',
          conversationId: 'conv_3',
          senderId: 'user_3',
          receiverId: currentUserId,
          message: 'Let\'s catch up over coffee around 10 AM.',
          createdAt: now.subtract(const Duration(hours: 1)),
          isRead: false,
        ),
      ],
    };
  }
}
