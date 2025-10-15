import 'package:equatable/equatable.dart';
import 'package:assignment/model/comment_model.dart';

class CommentsState extends Equatable {
  final List<CommentModel> comments;

  const CommentsState({this.comments = const []});

  CommentsState copyWith({List<CommentModel>? comments}) {
    return CommentsState(
      comments: comments ?? this.comments,
    );
  }

  @override
  List<Object?> get props => [comments];
}
