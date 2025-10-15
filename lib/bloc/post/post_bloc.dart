import 'package:assignment/bloc/post/post_event.dart';
import 'package:assignment/bloc/post/post_state.dart';
import 'package:assignment/data/post_api.dart';
import 'package:bloc/bloc.dart ';



class PostBloc extends Bloc<PostEvent, PostState>{
  final PostApi postApi;


  PostBloc(this.postApi): super(const PostState()) {
    on<FetchPosts>(_fetchPosts);
  }

 Future<void> _fetchPosts(FetchPosts event, Emitter<PostState> emit) async {
    emit(state.copyWith(status: PostStatus.loading));
    try {
      final posts = await postApi.fetchPosts();
      emit(state.copyWith(status: PostStatus.success, posts: posts));
    } catch (e) {
      emit(state.copyWith(status: PostStatus.failure, errorMessage: e.toString()));
    }
  }
}