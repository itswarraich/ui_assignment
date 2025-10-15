// class CommentModel {
//   final String userName;
//   final String content;
//   final String date;
//   final String profileImage;
//   final List<CommentModel> replies;
//   final bool isDummy; 
//   final int likeCount;
//   final int dislikeCount;

//   CommentModel({
//     required this.userName,
//     required this.content,
//     required this.date,
//     required this.profileImage,
//     this.replies = const [],
//     this.isDummy = false,
//     this.likeCount = 0,
//     this.dislikeCount = 0,
//   });
// }


class CommentModel {
  final String userName;
  final String content;
  final String date;
  final String profileImage;
  final bool isDummy;
  final int likeCount;
  final int dislikeCount;
  final List<CommentModel> replies;

  CommentModel({
    required this.userName,
    required this.content,
    required this.date,
    required this.profileImage,
    required this.isDummy,
    required this.likeCount,
    required this.dislikeCount,
    required this.replies,
  });
}