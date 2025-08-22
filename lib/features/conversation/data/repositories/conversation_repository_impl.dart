import 'package:wori_chat_app/features/conversation/data/datasources/conversations_remote_datasource.dart';
import 'package:wori_chat_app/features/conversation/domain/entitites/conversation_entity.dart';
import 'package:wori_chat_app/features/conversation/domain/repositories/conversation_repository.dart';

class ConversationRepositoryImpl implements ConversationsRepository{
  final ConversationsRemoteDatasource conversationsRemoteDatasource;

  ConversationRepositoryImpl({required this.conversationsRemoteDatasource});
  @override
  Future<List<Conversationentity>> fetchConversations() async {
    return await conversationsRemoteDatasource.fetchConversations();
  }
}
