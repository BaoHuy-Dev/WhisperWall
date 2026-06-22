import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/echo.dart';
import '../models/whisper.dart';

/// Lỗi "thân thiện" để hiển thị cho người dùng (đã được dịch sẵn thông điệp).
class ApiException implements Exception {
  final String message;
  const ApiException(this.message);

  @override
  String toString() => message;
}

/// Lớp gọi REST API tới jsonplaceholder.
///
/// - GET  /posts                  -> danh sách lời thì thầm
/// - GET  /posts/{id}/comments    -> tiếng vọng của 1 lời thì thầm
/// - POST /posts                  -> tạo lời thì thầm mới
class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration _timeout = Duration(seconds: 20);

  final http.Client _client;

  ApiService([http.Client? client]) : _client = client ?? http.Client();

  /// GET danh sách whisper.
  Future<List<Whisper>> fetchWhispers() async {
    final res = await _get(Uri.parse('$baseUrl/posts'));
    final data = _decodeList(res.body);
    return data
        .map((e) => Whisper.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// GET các tiếng vọng (comments) của một whisper.
  Future<List<Echo>> fetchEchoes(int whisperId) async {
    final res = await _get(Uri.parse('$baseUrl/posts/$whisperId/comments'));
    final data = _decodeList(res.body);
    return data.map((e) => Echo.fromJson(e as Map<String, dynamic>)).toList();
  }

  /// POST tạo một whisper mới.
  Future<Whisper> createWhisper({
    required int userId,
    required String title,
    required String body,
  }) async {
    final uri = Uri.parse('$baseUrl/posts');
    try {
      final res = await _client
          .post(
            uri,
            headers: const {'Content-Type': 'application/json; charset=UTF-8'},
            body: jsonEncode({
              'userId': userId,
              'title': title,
              'body': body,
            }),
          )
          .timeout(_timeout);

      // jsonplaceholder trả 201 Created khi POST thành công.
      if (res.statusCode != 200 && res.statusCode != 201) {
        throw ApiException('Máy chủ phản hồi lỗi (mã ${res.statusCode}).');
      }
      return Whisper.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
    } on http.ClientException {
      throw const ApiException(
          'Không có kết nối mạng. Kiểm tra Wi-Fi/4G rồi thử lại nhé.');
    } on TimeoutException {
      throw const ApiException('Hết thời gian chờ. Mạng có vẻ chậm, thử lại nhé.');
    } on FormatException {
      throw const ApiException('Dữ liệu trả về không hợp lệ.');
    }
  }

  // ---- Hàm dùng chung cho các request GET, gom xử lý lỗi ----
  Future<http.Response> _get(Uri uri) async {
    try {
      final res = await _client.get(uri).timeout(_timeout);
      if (res.statusCode != 200) {
        throw ApiException('Máy chủ phản hồi lỗi (mã ${res.statusCode}).');
      }
      return res;
    } on http.ClientException {
      throw const ApiException(
          'Không có kết nối mạng. Kiểm tra Wi-Fi/4G rồi thử lại nhé.');
    } on TimeoutException {
      throw const ApiException('Hết thời gian chờ. Mạng có vẻ chậm, thử lại nhé.');
    }
  }

  List<dynamic> _decodeList(String body) {
    try {
      return jsonDecode(body) as List<dynamic>;
    } on FormatException {
      throw const ApiException('Dữ liệu trả về không hợp lệ.');
    }
  }
}
