import 'package:dio/dio.dart';
import '../models/post.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: Duration(seconds: 5),
      receiveTimeout: Duration(seconds: 5),
    ),
  );

  Future<List<PostData>> fetchPosts() async {
    try {
      final res = await _dio.get('/posts');

      if (res.statusCode == 200) {
        final List data = res.data as List;
        return data.map((e) => PostData.fromJson(e)).toList();
      } else {
        throw Exception('Failed to fetch posts: ${res.statusCode}');
      }
    } catch (e) {
      throw Exception('API error: $e');
    }
  }

  Future<PostData> fetchPostById(int id) async {
    try {
      final res = await _dio.get('/posts/$id');

      if (res.statusCode == 200) {
        return PostData.fromJson(res.data);
      } else {
        throw Exception('Failed to fetch post id $id');
      }
    } catch (e) {
      throw Exception('API error: $e');
    }
  }
}
