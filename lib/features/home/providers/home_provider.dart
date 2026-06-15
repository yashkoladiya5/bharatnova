import 'package:flutter/foundation.dart';
import '../models/post_model.dart';
import '../../../core/repositories/post_repository.dart';
import '../../../core/services/location_service.dart';

class HomeProvider with ChangeNotifier {
  final PostRepository _postRepository;
  final LocationService _locationService;

  int _selectedTabIndex = 0;
  int _activeBottomNavIndex = 0;

  final Map<String, int> _activeImageIndexes = {};
  final Set<String> _expandedPostIds = {};

  List<PostModel> _posts = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  String? _errorMessage;
  int _currentPage = 1;
  static const int _limit = 10;

  String _currentCity = '';
  bool _isLocationLoading = false;
  String? _locationError;
  bool _notificationPermissionGranted = false;

  int get selectedTabIndex => _selectedTabIndex;
  int get activeBottomNavIndex => _activeBottomNavIndex;
  List<PostModel> get posts => _posts;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get hasMore => _hasMore;
  String? get errorMessage => _errorMessage;

  String get currentCity => _currentCity;
  bool get isLocationLoading => _isLocationLoading;
  String? get locationError => _locationError;
  bool get notificationPermissionGranted => _notificationPermissionGranted;

  HomeProvider({
    PostRepository? postRepository,
    LocationService? locationService,
  })  : _postRepository = postRepository ?? PostRepository(),
        _locationService = locationService ?? LocationService();

  void selectTab(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }

  void selectBottomNav(int index) {
    _activeBottomNavIndex = index;
    notifyListeners();
  }

  int getActiveImageIndex(String postId) {
    return _activeImageIndexes[postId] ?? 0;
  }

  void updateImageIndex(String postId, int imageIndex) {
    _activeImageIndexes[postId] = imageIndex;
    notifyListeners();
  }

  bool isPostExpanded(String postId) {
    return _expandedPostIds.contains(postId);
  }

  void toggleExpandPost(String postId) {
    if (_expandedPostIds.contains(postId)) {
      _expandedPostIds.remove(postId);
    } else {
      _expandedPostIds.add(postId);
    }
    notifyListeners();
  }

  bool isPostLiked(String postId) {
    return false;
  }

  void toggleLike(String postId) {}

  bool isPostBookmarked(String postId) {
    return false;
  }

  void toggleBookmark(String postId) {}

  Future<void> initializeLocation() async {
    _isLocationLoading = true;
    _locationError = null;
    notifyListeners();

    try {
      final bool notificationGranted = await _locationService.requestNotificationPermission();
      _notificationPermissionGranted = notificationGranted;

      final bool locationGranted = await _locationService.requestLocationPermission();
      if (!locationGranted) {
        _locationError = "Location permission denied. Showing all feeds.";
        _currentCity = "";
        notifyListeners();
        await fetchPosts();
        return;
      }

      final String city = await _locationService.getCurrentCity();
      _currentCity = city;
      _locationError = null;
      notifyListeners();

      await fetchPosts();
    } catch (e) {
      final String errorStr = e.toString();
      _currentCity = "";
      _locationError = errorStr.startsWith('Exception: ')
          ? errorStr.substring(11)
          : errorStr;
      notifyListeners();
      await fetchPosts();
    } finally {
      _isLocationLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshLocation() async {
    await initializeLocation();
  }

  Future<void> fetchPosts() async {
    _isLoading = true;
    _errorMessage = null;
    _currentPage = 1;
    _hasMore = true;
    notifyListeners();

    try {
      final paginatedResult = await _postRepository.getPosts(
        page: _currentPage,
        limit: _limit,
        city: _currentCity,
      );

      _posts = paginatedResult.posts;
      _hasMore = _posts.length < paginatedResult.total;
    } catch (e) {
      final errorStr = e.toString();
      _errorMessage = errorStr.startsWith('Exception: ')
          ? errorStr.substring(11)
          : errorStr;
      _posts = [];
      _hasMore = false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshPosts() async {
    _isLoading = true;
    _posts = [];
    _errorMessage = null;
    _currentPage = 1;
    _hasMore = true;
    notifyListeners();

    try {
      final paginatedResult = await _postRepository.getPosts(
        page: 1,
        limit: _limit,
        city: _currentCity,
      );

      _posts = paginatedResult.posts;
      _hasMore = _posts.length < paginatedResult.total;
    } catch (e) {
      final errorStr = e.toString();
      _errorMessage = errorStr.startsWith('Exception: ')
          ? errorStr.substring(11)
          : errorStr;
      _hasMore = false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMorePosts() async {
    if (_isLoading || _isLoadingMore || !_hasMore) return;

    _isLoadingMore = true;
    _errorMessage = null;
    notifyListeners();

    final int nextPage = _currentPage + 1;

    try {
      await Future.delayed(const Duration(milliseconds: 1200));

      final paginatedResult = await _postRepository.getPosts(
        page: nextPage,
        limit: _limit,
        city: _currentCity,
      );

      final List<PostModel> newPosts = paginatedResult.posts;

      if (newPosts.isNotEmpty) {
        _posts.addAll(newPosts);
        _currentPage = nextPage;
      }

      _hasMore = _posts.length < paginatedResult.total;
    } catch (e) {
      final errorStr = e.toString();
      _errorMessage = errorStr.startsWith('Exception: ')
          ? errorStr.substring(11)
          : errorStr;
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }
}
