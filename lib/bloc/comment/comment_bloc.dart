import 'package:assignment/bloc/comment/comment_event.dart';
import 'package:assignment/bloc/comment/comment_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:assignment/model/comment_model.dart';

// class CommentsBloc extends Bloc<CommentsEvent, CommentsState> {
//   CommentsBloc() : super(const CommentsState()) {
//     on<LoadCommentsEvent>(_onLoadComments);
//     on<AddCommentEvent>(_onAddComment);
//   }

//   void _onLoadComments(LoadCommentsEvent event, Emitter<CommentsState> emit) {
//     final List<CommentModel> comments = List<CommentModel>.from(event.comments);
//     emit(state.copyWith(comments: comments));
//   }

//   void _onAddComment(AddCommentEvent event, Emitter<CommentsState> emit) {
//     final updatedComments = List<CommentModel>.from(state.comments)
//       ..insert(0, event.newComment); // newest comment top pe
//     emit(state.copyWith(comments: updatedComments));
//   }
// }



class CommentsBloc extends Bloc<CommentsEvent, CommentsState> {
  CommentsBloc() : super(const CommentsState()) {
    on<LoadCommentsEvent>(_onLoadComments);
    on<AddCommentEvent>(_onAddComment);
  }

  void _onLoadComments(LoadCommentsEvent event, Emitter<CommentsState> emit) {
    emit(state.copyWith(comments: event.comments));
  }

  void _onAddComment(AddCommentEvent event, Emitter<CommentsState> emit) {
    final updatedComments = List<CommentModel>.from(state.comments)
      ..insert(0, event.newComment);
    emit(state.copyWith(comments: updatedComments));
  }
}