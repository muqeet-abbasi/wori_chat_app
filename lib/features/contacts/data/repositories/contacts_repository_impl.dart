import 'package:wori_chat_app/features/contacts/data/datasources/contacts_remote_datasource.dart';
import 'package:wori_chat_app/features/contacts/domain/entities/contact_entity.dart';
import 'package:wori_chat_app/features/contacts/domain/respositories/contacts_repository.dart';

class ContactsRepositoryImpl implements ContactsRepository {
  final ContactsRemoteDatasource remoteDatasource;

  ContactsRepositoryImpl({required this.remoteDatasource});

  @override
  Future<void> addContact({required String email}) async {
    await remoteDatasource.addContacts(email: email);
  }

  @override
  Future<List<ContactEntity>> fetchContacts() async {
    return await remoteDatasource.fetchContacts();
  }
}
