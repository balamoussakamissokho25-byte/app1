import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  static Future<dynamic> getData(String url) async {
    // code pour recuperer les donnees depuis l'API
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final value = jsonDecode(response.body);
        return value;
      } else {
        throw Exception(
          "Code d'erreur : ${response.statusCode} Raison : ${response.reasonPhrase}",
        );
      }
    } catch (e, stackTrace) {
      print("$e\n$stackTrace");
      return null;
    }
  }
}