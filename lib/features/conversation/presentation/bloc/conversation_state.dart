import 'package:wori_chat_app/features/conversation/domain/entitites/conversation_entity.dart';

abstract class ConversationState {}

class ConversationInitial extends ConversationState {}

class ConversationLoading extends ConversationState {}

class ConversationLoaded extends ConversationState {
  final List<Conversationentity> conversations;

  ConversationLoaded({required this.conversations});
}

class ConversationError extends ConversationState {
  final String message;

  ConversationError({required this.message});
}
