import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wori_chat_app/core/socket_service.dart';
import 'package:wori_chat_app/features/conversation/domain/usecases/fetch_conversation_use_case.dart';
import 'package:wori_chat_app/features/conversation/presentation/bloc/conversation_event.dart';
import 'package:wori_chat_app/features/conversation/presentation/bloc/conversation_state.dart';

class ConversationBloc extends Bloc<ConversationEvent, ConversationState> {
  final FetchConversationUseCase fetchConversationUseCase;
  final SocketService _socketService = SocketService();

  ConversationBloc({required this.fetchConversationUseCase})
    : super(ConversationInitial()) {
    on<FetchConversations>(_onFetchConversation);
    _initializeSocketlisteners();
  }

  void _initializeSocketlisteners(){
    try{
      _socketService.socket.on('conversationUpdated', _onConversationUpdated);
    }
    catch(e){
      print("Error initializing socket listeners : $e");
    }
  }

  Future<void> _onFetchConversation(
    FetchConversations event,
    Emitter<ConversationState> emit,
  ) async {
    emit(ConversationLoading());
    try {
      final conversations = await fetchConversationUseCase();
      emit(ConversationLoaded(conversations: conversations));
    } catch (error) {
      emit(ConversationError(message: 'Failed to load conversations'));
    }
  }

  void _onConversationUpdated(data){
    add(FetchConversations());
  }
}
