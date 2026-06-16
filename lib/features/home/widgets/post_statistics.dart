import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/constants.dart';
import '../models/post_model.dart';
import '../providers/home_provider.dart';

class PostStatistics extends StatefulWidget {
  final PostModel post;

  const PostStatistics({super.key, required this.post});

  @override
  State<PostStatistics> createState() => _PostStatisticsState();
}

class _PostStatisticsState extends State<PostStatistics> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeProvider>(context);
    final isLiked = provider.isPostLiked(widget.post.id);
    final isBookmarked = provider.isPostBookmarked(widget.post.id);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatItem(
          context: context,
          icon: isLiked ? Icons.favorite : Icons.favorite_border,
          color: isLiked ? Colors.red : AppColors.iconColor,
          label: (widget.post.likesCount + (isLiked ? 1 : 0)).toString(),
          onTap: () => provider.toggleLike(widget.post.id),
        ),
        _buildStatItem(
          context: context,
          icon: Icons.chat_bubble_outline,
          label: widget.post.commentsCount.toString(),
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) {
                return MyBottomSheet();
              },
            );
            // Scaffold.of(context).showBottomSheet((context) {
            //   return MyBottomSheet();
            // });
          },
        ),
        _buildStatItem(
          context: context,
          icon: Icons.repeat,
          label: widget.post.repostsCount.toString(),
          onTap: () {},
        ),
        _buildStatItem(
          context: context,
          icon: Icons.remove_red_eye_outlined,
          label: widget.post.viewsCount.toString(),
          onTap: () {},
        ),
        _buildStatItem(
          context: context,
          icon: isBookmarked ? Icons.bookmark : Icons.bookmark_border,
          color: isBookmarked ? Colors.amber : AppColors.iconColor,
          label: widget.post.bookmarksCount.toString(),
          onTap: () => provider.toggleBookmark(widget.post.id),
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
            Icon(icon, size: 17, color: color),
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

class MyBottomSheet extends StatefulWidget {
  const MyBottomSheet({super.key});

  @override
  State<MyBottomSheet> createState() => _MyBottomSheetState();
}

class _MyBottomSheetState extends State<MyBottomSheet> {
  List<String> commentData = [];
  bool isLoading = true;
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchCommentData();
  }

  Future<void> fetchCommentData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      commentData = prefs.getStringList("comment") ?? [];
      isLoading = false;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        height: 600,
        color: Colors.white,
        child: Column(
          children: [
            Container(
              height: 70,
              child: const Center(
                child: Text(
                  "Comments",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 25,
                    fontFamily: 'serif',
                  ),
                ),
              ),
            ),
            isLoading
                ? const SizedBox(
                    height: 470,
                    child: Center(child: CircularProgressIndicator()),
                  )
                : SizedBox(
                    height: 470,
                    child: commentData.isEmpty
                        ? const Center(
                            child: Text(
                              "No comments yet",
                              style: TextStyle(color: Colors.grey),
                            ),
                          )
                        : ListView.builder(
                            itemCount: commentData.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 60,
                                  color: Colors.grey[300],
                                  child: Row(
                                    children: [
                                      const SizedBox(width: 20),
                                      Container(
                                        height: 45,
                                        width: 45,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[400],
                                          borderRadius: BorderRadius.circular(
                                            50,
                                          ),
                                        ),
                                        child: const Icon(
                                          Icons.person,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            "User Demo",
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            commentData[index],
                                            style: const TextStyle(
                                              fontSize: 15,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
            Row(
              children: [
                Container(
                  height: 50,
                  width: MediaQuery.of(context).size.width / 1.2,
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Enter Comment",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(
                          color: Colors.black,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: IconButton(
                      style: const ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.blue),
                      ),
                      onPressed: () async {
                        if (_controller.text.trim().isNotEmpty) {
                          print("Sending comment");
                          SharedPreferences prefs =
                              await SharedPreferences.getInstance();
                          List<String> prevComments =
                              prefs.getStringList("comment") ?? [];

                          prevComments.add(_controller.text.trim());
                          await prefs.setStringList("comment", prevComments);

                          setState(() {
                            commentData = prevComments;
                          });

                          _controller.clear();
                        }
                      },
                      icon: const Icon(Icons.send),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
