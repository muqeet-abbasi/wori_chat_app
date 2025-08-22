import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:wori_chat_app/features/contacts/domain/usecases/add_contact_usecase.dart';
import 'package:wori_chat_app/features/contacts/domain/usecases/fetch_contact_usecase.dart';
import 'package:wori_chat_app/features/contacts/presentation/bloc/contacts_event.dart';
import 'package:wori_chat_app/features/contacts/presentation/bloc/contacts_state.dart';

class ContactsBloc extends Bloc<ContactsEvent, ContactsState> {
  final FetchContactUsecase fetchContactsUseCase;
  final AddContactUsecase addContactUseCase;

  ContactsBloc({
    required this.fetchContactsUseCase,
    required this.addContactUseCase,
  }) : super(ContactsInitial()) {
    on<FetchContacts>(_onFetchContacts);
    on<AddContact>(_onAddContact);
  }

  Future<void> _onFetchContacts(
    FetchContacts event,
    Emitter<ContactsState> emit,
  ) async {
    emit(ContactsLoading());
    try {
      final contacts = await fetchContactsUseCase();
      emit(ContactsLoaded(contacts));
    } catch (error) {
      emit(ContactsError('Failed to fetch contacts'));
    }
  }

  Future<void> _onAddContact(
    AddContact event, 
    Emitter<ContactsState> emit,
  ) async {
    emit(ContactsLoading());
    try {
      await addContactUseCase(email: event.email);
      emit(ContactAdded());
      add(FetchContacts());
    } catch (error) {
      emit(ContactsError('Failed to fetch contacts'));
    }
  }
}
