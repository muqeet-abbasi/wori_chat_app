import 'package:wori_chat_app/features/contacts/domain/entities/contact_entity.dart';
import 'package:wori_chat_app/features/contacts/domain/respositories/contacts_repository.dart';

class FetchContactUsecase {
  final ContactsRepository contactsRepository;

  FetchContactUsecase({required this.contactsRepository});

  Future<List<ContactEntity>> call() async {
    return await contactsRepository.fetchContacts();
  }
}
