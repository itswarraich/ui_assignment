import 'package:equatable/equatable.dart';
import 'package:assignment/model/comment_model.dart';

abstract class CommentsEvent extends Equatable {
  const CommentsEvent();

  @override
  List<Object?> get props => [];
}

class LoadCommentsEvent extends CommentsEvent {
  final List<CommentModel> comments;
  const LoadCommentsEvent(this.comments);

  @override
  List<Object?> get props => [comments];
}

class AddCommentEvent extends CommentsEvent {
  final CommentModel newComment;
  const AddCommentEvent(this.newComment);

  @override
  List<Object?> get props => [newComment];
}
