abstract class ChatEvent {}

class LoadMessagesevent extends ChatEvent {
  final String conversationId;

  LoadMessagesevent({required this.conversationId});
}

class SendMessageEvent extends ChatEvent {
  final String conversationId;
  final String content;

  SendMessageEvent({required this.conversationId, required this.content});
}


class ReceiveMessageEvent extends ChatEvent{
  final Map<String, dynamic> message;

  ReceiveMessageEvent({required this.message});
}