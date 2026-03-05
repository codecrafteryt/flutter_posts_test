import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/post_model.dart';
import '../service/api_service.dart';

final postProvider = FutureProvider<List<PostModel>>((ref) async {
  return ApiService().fetchPosts();
});
