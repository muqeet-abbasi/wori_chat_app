import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wori_chat_app/core/socket_service.dart';
import 'package:wori_chat_app/features/chat/data/datasources/messages_remote_data_source.dart';
import 'package:wori_chat_app/features/chat/data/repositories/message_repository_impl.dart';
import 'package:wori_chat_app/features/chat/domain/usecases/fetch_messages_use_case.dart';
import 'package:wori_chat_app/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:wori_chat_app/core/theme.dart';
import 'package:wori_chat_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:wori_chat_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:wori_chat_app/features/auth/domain/usecases/login_use_case.dart';
import 'package:wori_chat_app/features/auth/domain/usecases/register_use_case.dart';
import 'package:wori_chat_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:wori_chat_app/features/auth/presentation/pages/login_page.dart';
import 'package:wori_chat_app/features/contacts/data/datasources/contacts_remote_datasource.dart';
import 'package:wori_chat_app/features/contacts/data/repositories/contacts_repository_impl.dart';
import 'package:wori_chat_app/features/contacts/domain/respositories/contacts_repository.dart';
import 'package:wori_chat_app/features/contacts/domain/usecases/add_contact_usecase.dart';
import 'package:wori_chat_app/features/contacts/domain/usecases/fetch_contact_usecase.dart';
import 'package:wori_chat_app/features/contacts/presentation/bloc/contacts_bloc.dart';
import 'package:wori_chat_app/features/conversation/data/datasources/conversations_remote_datasource.dart';
import 'package:wori_chat_app/features/conversation/data/repositories/conversation_repository_impl.dart';
import 'package:wori_chat_app/features/conversation/domain/usecases/fetch_conversation_use_case.dart';
import 'package:wori_chat_app/features/conversation/presentation/bloc/conversation_bloc.dart';
import 'package:wori_chat_app/features/conversation/presentation/pages/conversations_page.dart';
import 'package:wori_chat_app/features/auth/presentation/pages/register_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  final socketService = SocketService();
  await socketService.initSocket();


  final authRepository = AuthRepositoryImpl(
    authRemoteDataSource: AuthRemoteDataSource(),
  );
  final conversationsRepository = ConversationRepositoryImpl(
    conversationsRemoteDatasource: ConversationsRemoteDatasource(),
  );
  final messagesRepository = MessageRepositoryImpl(
    remoteDataSource: MessagesRemoteDataSource(),
  );
  final contactsRepository = ContactsRepositoryImpl(remoteDatasource: ContactsRemoteDatasource());
  runApp(
    MyApp(
      authRepository: authRepository,
      conversationsRepository: conversationsRepository,
      messageRepository: messagesRepository,
      contactsRepository: contactsRepository,
    ),
  );
}

class MyApp extends StatelessWidget {
  final AuthRepositoryImpl authRepository;
  final ConversationRepositoryImpl conversationsRepository;
  final MessageRepositoryImpl messageRepository;
  final ContactsRepositoryImpl contactsRepository;
  const MyApp({
    super.key,
    required this.authRepository,
    required this.conversationsRepository,
    required this.messageRepository,
    required this.contactsRepository,
  });

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (_) => AuthBloc(
                registerUseCase: RegisterUseCase(repository: authRepository),
                loginUseCase: LoginUseCase(repository: authRepository),
              ),
        ),
        BlocProvider(
          create:
              (_) => ConversationBloc(
                fetchConversationUseCase: FetchConversationUseCase(
                  conversationsRepository,
                ),
              ),
        ),
        BlocProvider(
          create:
              (_) => ChatBloc(
                fetchMessagesUseCase: FetchMessagesUseCase(
                  messagesRepository: messageRepository,
                ),
              ),
        ),
        BlocProvider(
          create:
              (_) => ContactsBloc(
               fetchContactsUseCase: FetchContactUsecase(contactsRepository: contactsRepository),
               addContactUseCase: AddContactUsecase(contactsRepository: contactsRepository,)
              ),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: AppTheme.darkTheme,
        debugShowCheckedModeBanner: false,
        home: LoginPage(),
        routes: {
          '/login': (_) => LoginPage(),
          '/register': (_) => RegisterPage(),
          '/conversationPage': (_) => ConversationsPage(),
        },
      ),
    );
  }
}
//end at 7:42:15