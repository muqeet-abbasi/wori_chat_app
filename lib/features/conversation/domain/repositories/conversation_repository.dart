import 'package:wori_chat_app/features/conversation/domain/entitites/conversation_entity.dart';

abstract class ConversationsRepository {
  Future<List<Conversationentity>> fetchConversations();

  Future<String> checkOrCreateConversation({required String contactId});
}