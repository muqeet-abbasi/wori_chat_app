import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wori_chat_app/features/contacts/presentation/bloc/contacts_bloc.dart';
import 'package:wori_chat_app/features/contacts/presentation/bloc/contacts_event.dart';
import 'package:wori_chat_app/features/contacts/presentation/bloc/contacts_state.dart';

class ContactsPage extends StatefulWidget {
  const ContactsPage({super.key});

  @override
  State<ContactsPage> createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<ContactsBloc>(context).add(FetchContacts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: Text('Contacts', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocBuilder<ContactsBloc, ContactsState>(
        builder: (context, state) {
          if (state is ContactsLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is ContactsLoaded) {
            return ListView.builder(
              itemCount: state.contacts.length,
              itemBuilder: (context, index) {
                final contact = state.contacts[index];
                return ListTile(
                  textColor: Colors.white,
                  title: Text(contact.username),
                  subtitle: Text(contact.email),
                  onTap: () {
                    Navigator.pop(context, contact);
                  },
                );
              },
            );
          } else if (state is ContactsError) {
            return Center(child: Text(state.message));
          }
          return Center(child: Text('No contacts found'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(
          255,
          9,
          137,
          243,
        ), // FAB background color
        foregroundColor: Colors.white,
        onPressed: () => _showAddContactDialog(context),
        shape: CircleBorder(),
        child: Icon(Icons.add),
      ),
    );
  }
}

void _showAddContactDialog(BuildContext context) {
  final emailController = TextEditingController();

  showDialog(
    context: context,
    builder:
        (context) => AlertDialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          title: Text(
            'Add Contact',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          content: TextField(
            controller: emailController,
            decoration: InputDecoration(
              hintText: 'Enter contact email',
              hintStyle: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // Button background color
                foregroundColor: Colors.white, // Text (and icon) color
              ),
              onPressed: () {
                final email = emailController.text.trim();
                if (email.isNotEmpty) {
                  BlocProvider.of<ContactsBloc>(context).add(AddContact(email));
                }
              },
              child: Text('Add', style: Theme.of(context).textTheme.bodyMedium),
            ),
          ],
        ),
  );
}
