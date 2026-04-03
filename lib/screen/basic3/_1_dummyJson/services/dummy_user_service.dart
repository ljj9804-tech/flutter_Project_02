import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/dummy_user.dart';

class DummyUserService {

  static const String _baseUrl = 'https://dummyjson.com/users';

  static Future<List<DummyUser>> fetchUsers({
    int limit = 10,
    int skip = 0,
  }) async {
    final uri = Uri.parse(_baseUrl).replace(
      queryParameters: {
        'limit': limit.toString(),
        'skip': skip.toString(),
      },
    );
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;

      final List<dynamic> users = data['users'] as List<dynamic>;
      return users
          .map((u) => DummyUser.fromJson(u as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('사용자 로드 실패: ${response.statusCode}');
    }
  }
}