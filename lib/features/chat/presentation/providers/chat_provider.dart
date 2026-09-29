import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../data/repositories/chat_repository.dart';
import '../../models/chat_message.dart';
import '../../models/chat_preview.dart';

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return MockChatRepository();
});

class ChatState {
  final List<ChatPreview> conversations;
  final Map<String, List<ChatMessage>> messagesMap;
  final bool isLoading;
  final String searchQuery;
  final String? activeConversationId;

  const ChatState({
    this.conversations = const [],
    this.messagesMap = const {},
    this.isLoading = true,
    this.searchQuery = '',
    this.activeConversationId,
  });

  List<ChatPreview> get filteredConversations {
    if (searchQuery.trim().isEmpty) {
      return conversations;
    }
    final query = searchQuery.toLowerCase().trim();
    return conversations.where((c) {
      return c.userName.toLowerCase().contains(query) ||
          c.lastMessage.toLowerCase().contains(query);
    }).toList();
  }

  List<ChatMessage> getActiveMessages() {
    if (activeConversationId == null) return const [];
    return messagesMap[activeConversationId] ?? const [];
  }

  ChatPreview? getActiveConversation() {
    if (activeConversationId == null) return null;
    return conversations.where((c) => c.conversationId == activeConversationId).firstOrNull;
  }

  ChatState copyWith({
    List<ChatPreview>? conversations,
    Map<String, List<ChatMessage>>? messagesMap,
    bool? isLoading,
    String? searchQuery,
    String? activeConversationId,
  }) {
    return ChatState(
      conversations: conversations ?? this.conversations,
      messagesMap: messagesMap ?? this.messagesMap,
      isLoading: isLoading ?? this.isLoading,
      searchQuery: searchQuery ?? this.searchQuery,
      activeConversationId: activeConversationId ?? this.activeConversationId,
    );
  }
}

class ChatNotifier extends StateNotifier<ChatState> {
  final ChatRepository _repository;

  ChatNotifier(this._repository) : super(const ChatState()) {
    loadConversations();
  }

  Future<void> loadConversations() async {
    try {
      state = state.copyWith(isLoading: true);
      final chats = await _repository.getChats();
      state = state.copyWith(conversations: chats, isLoading: false);
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> openConversation(String conversationId) async {
    state = state.copyWith(activeConversationId: conversationId);
    await markAsRead(conversationId);
    await loadMessages(conversationId);
  }

  Future<void> loadMessages(String conversationId) async {
    try {
      final messages = await _repository.getMessages(conversationId);
      final updatedMap = Map<String, List<ChatMessage>>.from(state.messagesMap);
      updatedMap[conversationId] = messages;
      state = state.copyWith(messagesMap: updatedMap);
    } catch (_) {}
  }

  Future<void> sendMessage(String conversationId, String messageText) async {
    if (messageText.trim().isEmpty) return;

    try {
      final newMessage = await _repository.sendMessage(conversationId, messageText);

      // 1. Update messages list for this conversation
      final currentMessages = state.messagesMap[conversationId] ?? [];
      final updatedMessages = [...currentMessages, newMessage];

      final updatedMap = Map<String, List<ChatMessage>>.from(state.messagesMap);
      updatedMap[conversationId] = updatedMessages;

      // 2. Fetch re-ordered conversations
      final updatedChats = await _repository.getChats();

      state = state.copyWith(
        messagesMap: updatedMap,
        conversations: updatedChats,
      );
    } catch (_) {}
  }

  Future<void> markAsRead(String conversationId) async {
    try {
      await _repository.markConversationAsRead(conversationId);
      final updatedChats = await _repository.getChats();
      state = state.copyWith(conversations: updatedChats);
    } catch (_) {}
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void clearActiveConversation() {
    state = state.copyWith(activeConversationId: null);
  }
}

final chatProvider = StateNotifierProvider<ChatNotifier, ChatState>((ref) {
  final repository = ref.watch(chatRepositoryProvider);
  return ChatNotifier(repository);
});
