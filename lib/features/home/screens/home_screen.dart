import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/constants/constants.dart';
import '../providers/home_provider.dart';
import '../widgets/post_card_widget.dart';
import '../widgets/custom_bottom_nav.dart';
import '../widgets/shimmer_loading.dart';
import '../widgets/error_state_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<HomeProvider>(context, listen: false).initializeLocation();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;

    if (currentScroll >= maxScroll - 2.0) {
      final provider = Provider.of<HomeProvider>(context, listen: false);
      provider.loadMorePosts();
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeProvider>(context);

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 60,
          leading: IconButton(
            icon: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Image.asset(
                'assets/Drawer-icon.png',
                color: AppColors.primary,
                width: 28,
                height: 28,
                fit: BoxFit.contain,
              ),
            ),
            onPressed: () {},
          ),
          centerTitle: true,
          title: Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Image.asset(
              'assets/Bharatnova-logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: InkWell(
                onTap: () => provider.refreshLocation(),
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                    vertical: 4.0,
                  ),
                  child: provider.isLocationLoading
                      ? Shimmer.fromColors(
                          baseColor: AppColors.primary,
                          highlightColor: AppColors.primary.withValues(alpha: 0.4),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.location_on,
                                color: AppColors.primary,
                                size: 16,
                              ),
                              SizedBox(width: 2),
                              Text(
                                'Locating...',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        )
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.location_on,
                              color: AppColors.primary,
                              size: 16,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              provider.currentCity.isNotEmpty
                                  ? provider.currentCity
                                  : (provider.locationError != null
                                      ? 'Tap to Retry'
                                      : AppStrings.defaultLocation),
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ],
          bottom: const TabBar(
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorWeight: 2.5,
            labelPadding: EdgeInsets.symmetric(vertical: 8),
            tabs: [
              Tab(text: 'Post'),
              Tab(text: 'Nova'),
              Tab(text: 'News'),
              Tab(text: 'Article'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildPostTab(provider),
            const Center(
              child: Text(
                'Nova Feed',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
            const Center(
              child: Text(
                'News Feed',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
            const Center(
              child: Text(
                'Article Feed',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
          ],
        ),
        floatingActionButton: SizedBox(
          width: 58,
          height: 58,
          child: FloatingActionButton(
            onPressed: () {},
            elevation: 6,
            backgroundColor: AppColors.primary,
            shape: const CircleBorder(
              side: BorderSide(color: Colors.white, width: 3.5),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(48, 48),
                  painter: _SunburstPainter(),
                ),
                const Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 26,
                ),
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: const CustomBottomNav(),
      ),
    );
  }

  Widget _buildPostTab(HomeProvider provider) {
    if ((provider.isLoading || provider.isLocationLoading) && provider.posts.isEmpty) {
      return const FeedShimmerList(count: 3);
    }

    if (provider.errorMessage != null && provider.posts.isEmpty) {
      return ErrorStateWidget(
        errorMessage: provider.errorMessage!,
        onRetry: () => provider.fetchPosts(),
      );
    }

    if (provider.posts.isEmpty) {
      return const Center(
        child: Text(
          'No posts available at the moment.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => provider.refreshPosts(),
      color: AppColors.primary,
      child: ListView.separated(
        controller: _scrollController,
        itemCount: provider.posts.length + (provider.isLoadingMore ? 1 : 0),
        padding: const EdgeInsets.symmetric(vertical: 4),
        separatorBuilder: (context, index) => const SizedBox.shrink(),
        itemBuilder: (context, index) {
          if (index == provider.posts.length) {
            return const FeedShimmerCard();
          }
          final post = provider.posts[index];
          return PostCardWidget(post: post);
        },
      ),
    );
  }
}

class _SunburstPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.10)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;

    const int lineCount = 24;
    final double radius = size.width / 2;

    for (int i = 0; i < lineCount; i++) {
      final angle = (i * 2 * pi) / lineCount;
      final dx = center.dx + radius * cos(angle);
      final dy = center.dy + radius * sin(angle);
      canvas.drawLine(center, Offset(dx, dy), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
