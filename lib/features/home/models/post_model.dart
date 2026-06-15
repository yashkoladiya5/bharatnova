class PostModel {
  final String id;
  final String userName;
  final String userHandle;
  final String userAvatarUrl;
  final bool isVerified;
  final String timestamp;
  final String location;
  final bool isRepost;
  final String? repostedBy;
  final String contentText;
  final List<String> imageUrls;
  final int likesCount;
  final int commentsCount;
  final int repostsCount;
  final int viewsCount;
  final int bookmarksCount;
  final PostModel? nestedPost;
  final String? thumbnailUrl;
  final String? city;
  final String? state;
  final String? country;

  const PostModel({
    required this.id,
    required this.userName,
    required this.userHandle,
    required this.userAvatarUrl,
    required this.isVerified,
    required this.timestamp,
    required this.location,
    this.isRepost = false,
    this.repostedBy,
    required this.contentText,
    required this.imageUrls,
    required this.likesCount,
    required this.commentsCount,
    required this.repostsCount,
    required this.viewsCount,
    required this.bookmarksCount,
    this.nestedPost,
    this.thumbnailUrl,
    this.city,
    this.state,
    this.country,
  });

  bool get hasImages => imageUrls.isNotEmpty;
  bool get hasNestedPost => nestedPost != null;
  bool get hasThumbnail => thumbnailUrl != null;

  factory PostModel.fromJson(Map<String, dynamic> json) {
    final String rawUsername = json['username'] as String? ?? '';
    final String formattedHandle = rawUsername.startsWith('@') ? rawUsername : '@$rawUsername';

    return PostModel(
      id: (json['id'] ?? '').toString(),
      userName: json['name'] as String? ?? '',
      userHandle: formattedHandle,
      userAvatarUrl: json['profileImage'] as String? ?? '',
      isVerified: json['isVerified'] as bool? ?? true,
      timestamp: json['time'] as String? ?? '',
      location: json['location'] as String? ?? '',
      isRepost: json['isRepost'] as bool? ?? false,
      repostedBy: json['repostedBy'] as String?,
      contentText: json['postContent'] as String? ?? '',
      imageUrls: List<String>.from(json['postImages'] ?? []),
      likesCount: json['likes'] as int? ?? 0,
      commentsCount: json['comments'] as int? ?? 0,
      repostsCount: json['reposts'] as int? ?? 0,
      viewsCount: json['views'] as int? ?? 0,
      bookmarksCount: json['bookmarks'] as int? ?? 0,
      nestedPost: json['nestedPost'] != null
          ? PostModel.fromJson(json['nestedPost'] as Map<String, dynamic>)
          : null,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': userName,
      'username': userHandle.startsWith('@') ? userHandle.substring(1) : userHandle,
      'profileImage': userAvatarUrl,
      'isVerified': isVerified,
      'time': timestamp,
      'location': location,
      'isRepost': isRepost,
      'repostedBy': repostedBy,
      'postContent': contentText,
      'postImages': imageUrls,
      'likes': likesCount,
      'comments': commentsCount,
      'reposts': repostsCount,
      'views': viewsCount,
      'bookmarks': bookmarksCount,
      'nestedPost': nestedPost?.toJson(),
      'thumbnailUrl': thumbnailUrl,
      'city': city,
      'state': state,
      'country': country,
    };
  }
}
