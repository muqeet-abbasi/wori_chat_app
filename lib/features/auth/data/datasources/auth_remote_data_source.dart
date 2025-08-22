import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:wori_chat_app/features/auth/data/models/user_model.dart';

class AuthRemoteDataSource {
  final String baseUrl = 'http://10.0.2.2:6000/auth';

  Future<UserModel> login({required String email, required String password}) async {
    final responce = await http.post(
      Uri.parse('$baseUrl/login'),
      body: jsonEncode({'email':email,'password':password}), //Converts the Dart Map ({'email': email, 'password': password}) into a JSON string before sending it in the body of the request.
      headers: {'Content-Type':'application/json'} //Tells the server you're sending JSON data.
    );

    return UserModel.fromJson(jsonDecode(responce.body)['user']); //Converts the JSON string response into a Dart Map<String, dynamic>.
  }


  Future<UserModel> register({required String username, required String email, required String password}) async {
    final responce = await http.post(
      Uri.parse('$baseUrl/register'),
      body: jsonEncode({'username':username, 'email':email,'password':password}), 
      headers: {'Content-Type':'application/json'}
    );

    //print(responce.body);

    return UserModel.fromJson(jsonDecode(responce.body)['user']); 
  }

}