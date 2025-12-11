import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthLocalStorage {
  final storage = const FlutterSecureStorage();

  Future<void> saveToken(String token) async {
    await storage.write(key: 'authToken', value: token);
  }

  Future<String?> readToken() async {
    String? token = await storage.read(key: 'authToken');
    return token;
  }

  Future<void> deleteToken() async {
    await storage.delete(key: 'authToken');
  }
}
