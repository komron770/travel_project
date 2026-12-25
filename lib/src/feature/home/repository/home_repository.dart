import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class HomeRepository {
  static const String travelUrl = 'https://6b2e5dbee8db50601fe21139.mockapi.io/Travel_package';

  static Future<List<dynamic>> fetchQuotes() async {
    try {
      final response = await http.get(Uri.parse(travelUrl));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return json.decode(response.body) as List<dynamic>;
      }
      throw HttpException('Something went wrong');
    } on SocketException {
      throw Exception('No internet connection');
    } on TimeoutException {
      throw Exception('Slow internet connection');
    }
  }

    static const String traveUrl = 'https://6b2e5dbee8db50601fe21139.mockapi.io/Travel_package';

  static Future<void> delete(String id) async {
    try {
      final response = await http.delete(Uri.parse('$travelUrl/$id'));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException('Something went wrong');
      }
    } on SocketException {
      throw Exception('No internet connection');
    } on TimeoutException {
      throw Exception('Slow internet connection');
    }
  }
}
