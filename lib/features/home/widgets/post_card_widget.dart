import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/constants.dart';
import '../models/post_model.dart';
import '../providers/home_provider.dart';
import 'post_header.dart';
import 'post_content.dart';
import 'post_image_section.dart';
import 'nested_post_card.dart';
import 'post_statistics.dart';

class PostCardWidget extends StatelessWidget {
  final PostModel post;

  const PostCardWidget({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeProvider>(context);
    final isExpanded = provider.isPostExpanded(post.id);

    return Container(
      color: AppColors.cardBackground,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingLarge,
        vertical: AppSizes.paddingMedium,
      ),
      child: post.hasNestedPost
          ? _buildCaseBLayout(context, provider, isExpanded)
          : _buildCaseALayout(context, provider, isExpanded),
    );
  }

  Widget _buildCaseALayout(BuildContext context, HomeProvider provider, bool isExpanded) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PostHeader(
          post: post,
          onMorePressed: () {},
        ),
        const SizedBox(height: 8),
        PostContent(
          text: post.contentText,
          isExpanded: isExpanded,
          onExpandToggle: () => provider.toggleExpandPost(post.id),
        ),
        const SizedBox(height: 10),

        if (post.hasImages) ...[
          Container(
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(color: AppColors.border, width: 0.8),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PostImageSection(
                  key: ValueKey(post.id),
                  postId: post.id,
                  imageUrls: post.imageUrls,
                  height: post.id == 'post_1' ? 320 : 200,
                ),
                const Divider(height: 1, thickness: 0.8, color: AppColors.border),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
                  child: PostStatistics(post: post),
                ),
              ],
            ),
          ),
        ] else ...[
          const Divider(height: 1, thickness: 0.8, color: AppColors.border),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: PostStatistics(post: post),
          ),
        ],
        if (post.hasImages && post.imageUrls.length > 1) ...[
          const SizedBox(height: 10),
          _buildCarouselDots(context, post, provider),
        ],
      ],
    );
  }

  Widget _buildCaseBLayout(BuildContext context, HomeProvider provider, bool isExpanded) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PostHeader(
          post: post,
          onMorePressed: () {},
        ),
        const SizedBox(height: 8),
        PostContent(
          text: post.contentText,
          isExpanded: isExpanded,
          onExpandToggle: () => provider.toggleExpandPost(post.id),
        ),
        if (post.hasImages) ...[
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: PostImageSection(
              key: ValueKey(post.id),
              postId: post.id,
              imageUrls: post.imageUrls,
              height: post.id == 'post_1' ? 320 : 200,
            ),
          ),
        ],
        const SizedBox(height: 10),
        NestedPostCard(
          nestedPost: post.nestedPost!,
          bottomWidget: PostStatistics(post: post),
        ),
        if (post.hasImages && post.imageUrls.length > 1) ...[
          const SizedBox(height: 10),
          _buildCarouselDots(context, post, provider),
        ],
      ],
    );
  }

  Widget _buildCarouselDots(BuildContext context, PostModel post, HomeProvider provider) {
    final activeIndex = provider.getActiveImageIndex(post.id);
    final int count = post.imageUrls.length;
    if (count <= 1) return const SizedBox.shrink();

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (index) {
          final bool isActive = index == activeIndex;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            margin: const EdgeInsets.symmetric(horizontal: 2.0),
            height: isActive ? 6.0 : 3.5,
            width: isActive ? 6.0 : 3.5,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive
                  ? AppColors.primary
                  : const Color(0xFFDCDCDC),
            ),
          );
        },
      ),
    );
  }
}
