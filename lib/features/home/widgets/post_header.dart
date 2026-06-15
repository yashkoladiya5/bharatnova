import 'package:flutter/material.dart';
import '../../../core/constants/constants.dart';
import '../models/post_model.dart';
import 'user_avatar.dart';
import 'user_info_row.dart';

class PostHeader extends StatelessWidget {
  final PostModel post;
  final VoidCallback? onMorePressed;

  const PostHeader({
    super.key,
    required this.post,
    this.onMorePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (post.isRepost) ...[
          Padding(
            padding: const EdgeInsets.only(left: 6.0, bottom: 6.0),
            child: Row(
              children: [
                const Icon(
                  Icons.repeat,
                  color: AppColors.repostHeader,
                  size: 14,
                ),
                const SizedBox(width: 4),
                Text(
                  post.repostedBy ?? 'Reposted',
                  style: const TextStyle(
                    color: AppColors.repostHeader,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UserAvatar(
              imageUrl: post.userAvatarUrl,
              name: post.userName,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: UserInfoRow(
                userName: post.userName,
                userHandle: post.userHandle,
                isVerified: post.isVerified,
                timestamp: post.timestamp,
                location: post.location,
                onMorePressed: onMorePressed,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
