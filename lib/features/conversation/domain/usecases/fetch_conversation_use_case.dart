import 'package:wori_chat_app/features/conversation/domain/entitites/conversation_entity.dart';
import 'package:wori_chat_app/features/conversation/domain/repositories/conversation_repository.dart';

class FetchConversationUseCase {
  final ConversationsRepository repository;

  FetchConversationUseCase(this.repository);

  Future<List<Conversationentity>> call() async {
    return repository.fetchConversations();
  }
}
