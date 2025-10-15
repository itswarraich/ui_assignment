import 'package:assignment/model/comment_model.dart';
import 'package:flutter/material.dart';

class CommentItem extends StatefulWidget {
  final CommentModel comment;

  const CommentItem({super.key, required this.comment});

  @override
  State<CommentItem> createState() => _CommentItemState();
}

class _CommentItemState extends State<CommentItem> {
  late int likeCount;
  late int dislikeCount;
  bool isLiked = false;
  bool isDisliked = false;

  @override
  void initState() {
    super.initState();
    // If comment is dummy (prefilled), use the provided counts.
    // For newly added comments (isDummy == false), like/dislike start at 0.
    likeCount = widget.comment.isDummy ? widget.comment.likeCount : 0;
    dislikeCount = widget.comment.isDummy ? widget.comment.dislikeCount : 0;
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.comment;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage(c.profileImage),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name + date
                Row(
                  children: [
                    Text(c.userName,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87)),
                    const SizedBox(width: 6),
                    Text(c.date,
                        style: const TextStyle(color: Colors.grey, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 2),
                Text(c.content),
                const SizedBox(height: 4),

                // Like / Dislike icons
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          // toggle behavior with counts:
                          if (isLiked) {
                            // undo like
                            likeCount = (likeCount > 0) ? likeCount - 1 : 0;
                            isLiked = false;
                          } else {
                            // first click on a new comment should show 1 (since likeCount was 0)
                            likeCount = likeCount + 1;
                            isLiked = true;
                            if (isDisliked) {
                              // remove a dislike if it was on
                              dislikeCount = (dislikeCount > 0) ? dislikeCount - 1 : 0;
                              isDisliked = false;
                            }
                          }
                        });
                      },
                      child: Row(
                        children: [
                          Icon(
                            isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                            color: isLiked ? Colors.blue : Colors.grey,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          if (likeCount > 0)
                            Text("$likeCount", style: const TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isDisliked) {
                            dislikeCount = (dislikeCount > 0) ? dislikeCount - 1 : 0;
                            isDisliked = false;
                          } else {
                            dislikeCount = dislikeCount + 1;
                            isDisliked = true;
                            if (isLiked) {
                              likeCount = (likeCount > 0) ? likeCount - 1 : 0;
                              isLiked = false;
                            }
                          }
                        });
                      },
                      child: Row(
                        children: [
                          Icon(
                            isDisliked ? Icons.thumb_down : Icons.thumb_down_outlined,
                            color: isDisliked ? Colors.red : Colors.grey,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          if (dislikeCount > 0)
                            Text("$dislikeCount", style: const TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                  ],
                ),

                // Nested replies
                if (c.replies.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(left: 40.0, top: 8),
                    child: Column(
                      children: c.replies.map((reply) => CommentItem(comment: reply)).toList(),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
