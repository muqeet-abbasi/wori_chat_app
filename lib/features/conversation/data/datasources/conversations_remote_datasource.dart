import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:wori_chat_app/features/conversation/data/models/conversation_model.dart';

class ConversationsRemoteDatasource {
  final String baseUrl = 'http://10.0.2.2:6000';
  final _storage = FlutterSecureStorage();

  Future<List<ConversationModel>> fetchConversations() async {
    String token = await _storage.read(key: 'token') ?? '';
    // String token =
    //     'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImNhYzNlOWZmLWQ1YTQtNGRiYi04MzQzLTYzNTgwNDc0ZGNlZCIsImlhdCI6MTc1MzA0ODQ1NSwiZXhwIjoxNzUzMDg0NDU1fQ.ihWvs1GbQsA7mxa6h8yqXugSBPSvOlBQlBQ6MI6Fr5A';
    final responce = await http.get(
      Uri.parse('$baseUrl/conversations'),
      headers: {'Authorization': 'Bearer $token'},
    );
    print("token: $token");

    if (responce.statusCode == 200) {
      List data = jsonDecode(responce.body);
      return data.map((json) => ConversationModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to fetch conversations');
    }
  }


}
