import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:stress_rant/feature/comment/controller/create_comment_controller.dart';
import 'package:stress_rant/feature/comment/controller/single_postCOntroller.dart';
import '../../home/model/post_response.dart';

class CommentScreen extends StatelessWidget {
  final String postId;
  final Post post;
  final Comment comment;

  const CommentScreen({super.key, required this.postId, required this.post, required this.comment});

  @override
  Widget build(BuildContext context) {
    final CommentController controller = Get.put(CommentController());
    final SinglePostController singlePostController = Get.put(SinglePostController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      singlePostController.fetchSinglePostComments(postId);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Postpartum'),
        leading: const BackButton(),
      ),
      body: Column(
        children: [
          const Divider(),
          Expanded(
            child: Obx(() => singlePostController.isLoading.value
                ? const Center(child: CircularProgressIndicator())
                : singlePostController.errorMessage.value.isNotEmpty
                ? Center(child: Text(singlePostController.errorMessage.value))
                : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: singlePostController.comments.length,
              itemBuilder: (context, index) {
                return _buildComment(
                  comment: singlePostController.comments[index],
                  depth: 0,
                  controller: controller,
                  singlePostController: singlePostController,
                );
              },
            )),
          ),
          _buildCommentInput(controller, singlePostController),
        ],
      ),
    );
  }

  Widget _buildComment({
    required Comment comment,
    required int depth,
    required CommentController controller,
    required SinglePostController singlePostController,
  }) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(left: 20.0 * depth, bottom: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: depth == 0 ? Colors.yellow : Colors.grey[300],
                child: Icon(
                  comment.user?.username != null ? Icons.person : Icons.pets,
                  color: Colors.black,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: depth == 0 ? Colors.grey[100] : Colors.grey[50],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        comment.user?.username ?? 'Anonymous',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Text(comment.content ?? 'No content'),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Text(
                          //   _formatTime(comment.createdAt),
                          //   style: const TextStyle(color: Colors.grey, fontSize: 12),
                          // ),
                          Row(
                            children: [
                              const Icon(Icons.thumb_up_alt_outlined, size: 18),
                              const SizedBox(width: 12),
                              GestureDetector(
                                onTap: () {
                                  controller.activeReplyCommentId(comment.id ?? '');
                                },
                                child: const Icon(Icons.reply_outlined, size: 18),
                              ),
                              const SizedBox(width: 12),
                              const Icon(Icons.share_outlined, size: 18),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        // Replies at the bottom
        // if (comment.replies != null && comment.replies!.isNotEmpty)
        //   ...comment.replies!.map((reply) => _buildComment(
        //     // comment: reply,
        //     depth: depth + 1,
        //     controller: controller,
        //     singlePostController: singlePostController,
        //   )),
      ],
    );
  }

  Widget _buildCommentInput(CommentController controller, SinglePostController singlePostController) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Obx(() => Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller.commentController,
                decoration: InputDecoration(
                  hintText: controller.activeReplyCommentId.value.isNotEmpty
                      ? 'Reply to comment...'
                      : 'Add a comment...',
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  errorText:
                  controller.errorMessage.value.isNotEmpty ? controller.errorMessage.value : null,
                ),
                maxLines: null,
                keyboardType: TextInputType.multiline,
              ),
            ),
            const SizedBox(width: 10),
            Obx(() => controller.isLoading.value
                ? const CircularProgressIndicator()
                : IconButton(
              icon: const Icon(Icons.send),
              onPressed: () async {
                if (controller.commentController.text.trim().isNotEmpty) {
                  if (controller.activeReplyCommentId.value.isNotEmpty) {
                    // 发送回复
                    await controller.createReply(
                      postId: postId,
                      parentCommentId: controller.activeReplyCommentId.value,
                      content: controller.commentController.text.trim(),
                    );
                  } else {
                    // 发送新评论
                    await controller.createComment(
                      postId: postId,
                    );
                  }

                  if (controller.errorMessage.value.isEmpty) {
                    controller.commentController.clear();
                    controller.clearReplyState();
                    await singlePostController.fetchSinglePostComments(postId);
                    Get.snackbar(
                      'Success',
                      controller.activeReplyCommentId.value.isNotEmpty
                          ? 'Reply posted successfully'
                          : 'Comment posted successfully',
                    );
                  } else {
                    Get.snackbar('Error', controller.errorMessage.value);
                  }
                }
              },
            )),
          ],
        )),
      ),
    );
  }

  String _formatTime(String? createdAt) {
    if (createdAt == null) return 'Unknown time';
    try {
      final dateTime = DateTime.parse(createdAt).toLocal();
      final now = DateTime.now();
      final difference = now.difference(dateTime);
      if (difference.inDays > 0) {
        return '${difference.inDays}d ago';
      } else if (difference.inHours > 0) {
        return '${difference.inHours}h ago';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes}m ago';
      } else {
        return 'Just now';
      }
    } catch (e) {
      return 'Invalid time';
    }
  }
}
