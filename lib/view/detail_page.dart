import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:assignment/widgets/BoldText.dart';
import 'package:assignment/widgets/LightText.dart';
import 'package:assignment/widgets/custom_icon_button.dart';
import 'package:assignment/widgets/comment_section.dart';
import 'package:assignment/bloc/comment/comment_bloc.dart';
import 'package:assignment/bloc/comment/comment_event.dart';
import 'package:assignment/bloc/comment/comment_state.dart';
import 'package:assignment/model/comment_model.dart';

class DetailsScreen extends StatefulWidget {
  final String title;
  final String body;
  final int id;

  const DetailsScreen({
    super.key,
    required this.title,
    required this.body,
    required this.id,
  });

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  bool isLiked = false;
  int likeCount = 20;
  int shareCount = 3;
  final TextEditingController _controller = TextEditingController();

  // Capitalize first letter function........................//
  String _capitalizeFirstLetter(String text) {
    if (text.isEmpty) return '';
    return text[0].toUpperCase() + text.substring(1);
  }

  // Date formatting function.................................//
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  // Proper dummy comments with 2 parents for testing filters...............//
  final List<CommentModel> _dummyComments = [
    CommentModel(
      userName: 'Ali Raza',
      content: 'This post is amazing!',
      date: '4d ago',
      profileImage: 'assets/images/profile.png',
      isDummy: true,
      likeCount: 26,
      dislikeCount: 2,
      replies: [
        CommentModel(
          userName: 'Sara',
          content: 'Yes, I totally agree with you!',
          date: '3d ago',
          profileImage: 'assets/images/profile.png',
          isDummy: true,
          likeCount: 12,
          dislikeCount: 0,
          replies: [],
        ),
        CommentModel(
          userName: 'Ahmed',
          content: 'Great insights shared here.',
          date: '2d ago',
          profileImage: 'assets/images/profile.png',
          isDummy: true,
          likeCount: 8,
          dislikeCount: 1,
          replies: [],
        ),
      ],
    ),
    CommentModel(
      userName: 'Fatima Khan',
      content: 'Very informative post, learned a lot!',
      date: '1d ago', 
      profileImage: 'assets/images/profile.png',
      isDummy: true,
      likeCount: 15,
      dislikeCount: 0,
      replies: [],
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Load dummy comments into the bloc when the screen initializes.......//
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CommentsBloc>().add(LoadCommentsEvent(_dummyComments));
    });
  }

  int getTotalComments(List<CommentModel> comments) {
    int total = 0;
    for (var c in comments) {
      total += 1;
      total += c.replies.length;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Boldtext(text: "Posts", size: 18, color: Colors.black),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Boldtext(
                    text: _capitalizeFirstLetter(widget.title),
                    size: 18,
                    color: Colors.black,
                    textOverflow: TextOverflow.visible,
                  ),
                  const SizedBox(height: 10),
                  Lighttext(
                    text: _capitalizeFirstLetter(widget.body),
                    size: 14,
                    color: Colors.black87,
                  ),
                  const SizedBox(height: 16),

                  // Like / Comment / Share Row with Bloc...................//
                  BlocBuilder<CommentsBloc, CommentsState>(
                    builder: (context, state) {
                      final totalComments = getTotalComments(state.comments);
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          CustomIconButton(
                            icon: isLiked
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: isLiked ? Colors.red : Colors.grey,
                            label: "$likeCount",
                            onTap: () {
                              setState(() {
                                isLiked = !isLiked;
                                likeCount += isLiked ? 1 : -1;
                              });
                            },
                          ),
                          CustomIconButton(
                            icon: Icons.comment,
                            color: Colors.grey,
                            label: "$totalComments",
                            onTap: () {},
                          ),
                          CustomIconButton(
                            icon: Icons.share,
                            color: Colors.grey,
                            label: "$shareCount",
                            onTap: () {},
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  // Bloc-based comments section call here  ...........................//
                  const CommentsSection(),
                ],
              ),
            ),
          ),

          // TextField to add new comment...................//
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Add a comment...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.indigo),
                  onPressed: () {
                    if (_controller.text.trim().isNotEmpty) {
                      final newComment = CommentModel(
                        userName: "You",
                        content: _controller.text.trim(),
                        date: _formatDate(DateTime.now()),
                        profileImage: 'assets/images/profile.png',
                        isDummy: false,
                        likeCount: 0,
                        dislikeCount: 0,
                        replies: [],
                      );

                    
                      context.read<CommentsBloc>().add(AddCommentEvent(newComment));
                      _controller.clear();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}