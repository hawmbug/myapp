import 'dart:convert';

import 'package:http/http.dart' as http;

class AuthService {

  static const String baseUrl =
      "https://YOURPROJECT.mockapi.io";

  // REGISTER

  static Future register({

    required String email,
    required String password,
    required String username,

  }) async {

    await http.post(

      Uri.parse("$baseUrl/users"),

      headers: {
        "Content-Type": "application/json",
      },

      body: jsonEncode({

        "email": email,
        "password": password,
        "username": username,

      }),
    );
  }

  // LOGIN

  static Future<bool> login({

    required String email,
    required String password,

  }) async {

    final response = await http.get(
      Uri.parse("$baseUrl/users"),
    );

    final data = jsonDecode(response.body);

    for(var user in data){

      if(user['email'] == email &&
          user['password'] == password){

        return true;
      }
    }

    return false;
  }
}