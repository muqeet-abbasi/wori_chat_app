import 'package:wori_chat_app/features/conversation/domain/repositories/conversation_repository.dart';

class checkOrCreateConversationUseCase {
  final ConversationsRepository repository;

  checkOrCreateConversationUseCase(this.repository);

  Future<String> call ({required String contactId}) async {
    return repository.checkOrCreateConversation(contactId: contactId);
  }
}