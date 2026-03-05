import 'package:dio/dio.dart';

import '../model/post_model.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<List<PostModel>> fetchPosts() async {
    final response = await _dio.get(
      'https://jsonplaceholder.typicode.com/posts',
    );

    final List<dynamic> data = response.data as List<dynamic>;

    return data.map((e) => PostModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}
