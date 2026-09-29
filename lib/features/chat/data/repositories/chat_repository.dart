import '../../models/chat_message.dart';
import '../../models/chat_preview.dart';
import '../mock/chat_mock_data.dart';

abstract class ChatRepository {
  Future<List<ChatPreview>> getChats();
  Future<List<ChatMessage>> getMessages(String conversationId);
  Future<ChatMessage> sendMessage(String conversationId, String message);
  Future<void> markConversationAsRead(String conversationId);
}

class MockChatRepository implements ChatRepository {
  late List<ChatPreview> _conversations;
  late Map<String, List<ChatMessage>> _messagesMap;

  MockChatRepository() {
    _conversations = List.from(ChatMockData.getMockConversations());
    _messagesMap = Map.from(ChatMockData.getMockMessageHistory());
  }

  @override
  Future<List<ChatPreview>> getChats() async {
    await Future.delayed(const Duration(milliseconds: 300));
    // Sort by most recent activity
    _conversations.sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime));
    return List.unmodifiable(_conversations);
  }

  @override
  Future<List<ChatMessage>> getMessages(String conversationId) async {
    await Future.delayed(const Duration(milliseconds: 250));
    final messages = _messagesMap[conversationId] ?? [];
    return List.unmodifiable(messages);
  }

  @override
  Future<ChatMessage> sendMessage(String conversationId, String messageText) async {
    await Future.delayed(const Duration(milliseconds: 200));

    final now = DateTime.now();
    final newMessage = ChatMessage(
      messageId: 'msg_${now.millisecondsSinceEpoch}',
      conversationId: conversationId,
      senderId: ChatMockData.currentUserId,
      receiverId: _getUserIdForConversation(conversationId),
      message: messageText,
      createdAt: now,
      isRead: true,
      type: ChatMessageType.text,
    );

    // Add to message history
    if (!_messagesMap.containsKey(conversationId)) {
      _messagesMap[conversationId] = [];
    }
    _messagesMap[conversationId]!.add(newMessage);

    // Update conversation preview
    final index = _conversations.indexWhere((c) => c.conversationId == conversationId);
    if (index >= 0) {
      _conversations[index] = _conversations[index].copyWith(
        lastMessage: messageText,
        lastMessageTime: now,
      );
      // Re-sort so updated conversation rises to top
      _conversations.sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime));
    }

    return newMessage;
  }

  @override
  Future<void> markConversationAsRead(String conversationId) async {
    await Future.delayed(const Duration(milliseconds: 150));

    final index = _conversations.indexWhere((c) => c.conversationId == conversationId);
    if (index >= 0) {
      _conversations[index] = _conversations[index].copyWith(unreadCount: 0);
    }

    if (_messagesMap.containsKey(conversationId)) {
      _messagesMap[conversationId] = _messagesMap[conversationId]!
          .map((m) => m.copyWith(isRead: true))
          .toList();
    }
  }

  String _getUserIdForConversation(String conversationId) {
    final conv = _conversations.where((c) => c.conversationId == conversationId).firstOrNull;
    return conv?.userId ?? 'unknown';
  }
}
