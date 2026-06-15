import '../constants/api_constants.dart';
import '../services/api_service.dart';
import '../../features/home/models/post_model.dart';

class PaginatedPosts {
  final List<PostModel> posts;
  final int total;
  final int page;
  final int limit;

  PaginatedPosts({
    required this.posts,
    required this.total,
    required this.page,
    required this.limit,
  });
}

class PostRepository {
  final ApiService _apiService;

  PostRepository({ApiService? apiService}) : _apiService = apiService ?? ApiService();

  Future<PaginatedPosts> getPosts({
    required int page,
    required int limit,
    String? city,
  }) async {
    try {
      final Map<String, String> queryParams = {
        'page': page.toString(),
        'limit': limit.toString(),
      };
      if (city != null && city.isNotEmpty) {
        queryParams['city'] = city;
      }

      final responseMap = await _apiService.get(
        ApiConstants.postsUrl,
        queryParams: queryParams,
      );

      final List<dynamic> dataArray = responseMap['data'] as List<dynamic>? ?? [];
      final List<PostModel> fetchedPosts = dataArray
          .map((item) => PostModel.fromJson(item as Map<String, dynamic>))
          .toList();

      return PaginatedPosts(
        posts: fetchedPosts,
        total: responseMap['total'] as int? ?? 0,
        page: responseMap['page'] as int? ?? 1,
        limit: responseMap['limit'] as int? ?? 10,
      );
    } catch (e) {
      rethrow;
    }
  }
}
