import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/constants/constants.dart';

class ShimmerContainer extends StatelessWidget {
  final double width;
  final double height;
  final BoxShape shape;
  final BorderRadius? borderRadius;

  const ShimmerContainer({
    super.key,
    required this.width,
    required this.height,
    this.shape = BoxShape.rectangle,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFE5E7EB),
      highlightColor: const Color(0xFFF3F4F6),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: const Color(0xFFE5E7EB),
          shape: shape,
          borderRadius: shape == BoxShape.rectangle
              ? (borderRadius ?? BorderRadius.circular(4.0))
              : null,
        ),
      ),
    );
  }
}

class AvatarShimmer extends StatelessWidget {
  final double radius;

  const AvatarShimmer({
    super.key,
    this.radius = AppSizes.avatarRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ShimmerContainer(
      width: radius * 2,
      height: radius * 2,
      shape: BoxShape.circle,
    );
  }
}

class TextShimmer extends StatelessWidget {
  final int lines;

  const TextShimmer({
    super.key,
    this.lines = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(lines, (index) {
        final double widthFactor = index == lines - 1 ? 0.6 : 1.0;
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return ShimmerContainer(
                width: constraints.maxWidth * widthFactor,
                height: 14.0,
              );
            },
          ),
        );
      }),
    );
  }
}

class ImageShimmer extends StatelessWidget {
  final double height;

  const ImageShimmer({
    super.key,
    this.height = 200,
  });

  @override
  Widget build(BuildContext context) {
    return ShimmerContainer(
      width: double.infinity,
      height: height,
      borderRadius: BorderRadius.circular(8.0),
    );
  }
}

class FeedShimmerCard extends StatelessWidget {
  const FeedShimmerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.cardBackground,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingLarge,
        vertical: AppSizes.paddingMedium,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AvatarShimmer(),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const ShimmerContainer(width: 100, height: 14),
                        const SizedBox(width: 6),
                        const ShimmerContainer(width: 60, height: 12),
                        const Spacer(),
                        const ShimmerContainer(width: 24, height: 24, shape: BoxShape.circle),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const ShimmerContainer(width: 120, height: 12),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const TextShimmer(lines: 3),
          const SizedBox(height: 12),
          const ImageShimmer(height: 200),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(5, (index) {
              return const ShimmerContainer(width: 45, height: 18);
            }),
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

class FeedShimmerList extends StatelessWidget {
  final int count;

  const FeedShimmerList({
    super.key,
    this.count = 3,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: count,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: 4),
      separatorBuilder: (context, index) => const Divider(height: 1, color: AppColors.border, thickness: 0.8),
      itemBuilder: (context, index) => const FeedShimmerCard(),
    );
  }
}
