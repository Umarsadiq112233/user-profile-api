import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:week4_api_integration/model/user.dart';

class ApiException implements Exception {
  final String message;
  ApiException(this.message);
  @override
  String toString() => 'ApiException: $message';
}

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  final http.Client _client;
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<User>> fetchUsers() async {
    final uri = Uri.parse('$_baseUrl/users');
    try {
      final res = await _client.get(uri).timeout(const Duration(seconds: 12));

      if (res.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(res.body) as List<dynamic>;
        return jsonList.map((e) => User.fromJson(e as Map<String, dynamic>)).toList();
      } else {
        throw ApiException('Failed with status: ${res.statusCode}');
      }
    } on SocketException {
      throw ApiException('No Internet connection');
    } on HttpException {
      throw ApiException('HTTP error');
    } on FormatException {
      throw ApiException('Bad response format');
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Unexpected error: $e');
    }
  }

  Future<User> fetchUser(int id) async {
    final uri = Uri.parse('$_baseUrl/users/$id');
    try {
      final res = await _client.get(uri).timeout(const Duration(seconds: 12));

      if (res.statusCode == 200) {
        final Map<String, dynamic> jsonMap = jsonDecode(res.body) as Map<String, dynamic>;
        return User.fromJson(jsonMap);
      } else {
        throw ApiException('Failed with status: ${res.statusCode}');
      }
    } on SocketException {
      throw ApiException('No Internet connection');
    } on HttpException {
      throw ApiException('HTTP error');
    } on FormatException {
      throw ApiException('Bad response format');
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Unexpected error: $e');
    }
  }
}
