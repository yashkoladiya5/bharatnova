import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/constants.dart';
import '../models/post_model.dart';
import '../providers/home_provider.dart';

class PostStatistics extends StatelessWidget {
  final PostModel post;

  const PostStatistics({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeProvider>(context);
    final isLiked = provider.isPostLiked(post.id);
    final isBookmarked = provider.isPostBookmarked(post.id);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatItem(
          context: context,
          icon: isLiked ? Icons.favorite : Icons.favorite_border,
          color: isLiked ? Colors.red : AppColors.iconColor,
          label: (post.likesCount + (isLiked ? 1 : 0)).toString(),
          onTap: () => provider.toggleLike(post.id),
        ),
        _buildStatItem(
          context: context,
          icon: Icons.chat_bubble_outline,
          label: post.commentsCount.toString(),
          onTap: () {},
        ),
        _buildStatItem(
          context: context,
          icon: Icons.repeat,
          label: post.repostsCount.toString(),
          onTap: () {},
        ),
        _buildStatItem(
          context: context,
          icon: Icons.remove_red_eye_outlined,
          label: post.viewsCount.toString(),
          onTap: () {},
        ),
        _buildStatItem(
          context: context,
          icon: isBookmarked ? Icons.bookmark : Icons.bookmark_border,
          color: isBookmarked ? Colors.amber : AppColors.iconColor,
          label: post.bookmarksCount.toString(),
          onTap: () => provider.toggleBookmark(post.id),
        ),
        _buildStatItem(
          context: context,
          icon: Icons.share_outlined,
          label: 'Share',
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildStatItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color color = AppColors.iconColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 17,
              color: color,
            ),
            const SizedBox(width: 5.5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.0,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
