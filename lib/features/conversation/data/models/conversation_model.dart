import 'package:wori_chat_app/features/conversation/domain/entitites/conversation_entity.dart';

class ConversationModel extends Conversationentity {
  ConversationModel({
    required id,
    required participantName,
    required lastMessage,
    required lastMessageItem,
  }) : super(
         id: id,
         participantName: participantName,
         lastMessage: lastMessage,
         lastMessageItem: lastMessageItem,
       );

  factory ConversationModel.fromJson(Map<String, dynamic> json) {
    return ConversationModel(
      id: json['conversation_id'],
      participantName: json['participant_name'],
      lastMessage: json['last_message'],
      lastMessageItem: DateTime.parse(json['last_message_time'],)
    );
  }
}
