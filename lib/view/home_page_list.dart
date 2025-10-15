import 'package:assignment/bloc/post/post_bloc.dart';
import 'package:assignment/bloc/post/post_event.dart';
import 'package:assignment/bloc/post/post_state.dart';
import 'package:assignment/view/detail_page.dart';
import 'package:assignment/widgets/BoldText.dart';
import 'package:assignment/widgets/LightText.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageList extends StatefulWidget {
  const HomePageList({super.key});

  @override
  State<HomePageList> createState() => _HomePageListState();
}

class _HomePageListState extends State<HomePageList> {
  bool _isFetched = false; 

  String captalizeFirstLetter(String text) {
    if (text.isEmpty) return '';
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // safe place to call Bloc after context is ready......................//
    if (!_isFetched) {
      context.read<PostBloc>().add(FetchPosts());
      _isFetched = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Boldtext(text: "Threads", size: 20, color: Colors.black),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add, color: Colors.black),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<PostBloc, PostState>(
          builder: (context, state) {
            if (state.status == PostStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.status == PostStatus.failure) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '⚠️ \n${state.errorMessage }',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () {
                        context.read<PostBloc>().add(FetchPosts());
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text("Retry"),
                    ),
                  ],
                ),
              );
            }

            if (state.status == PostStatus.success) {
              final posts = state.posts;
              if (posts.isEmpty) {
                return const Center(child: Text('No posts found.'));
              }

              return ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final post = posts[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailsScreen(
                            title: post.title ?? "No Title",
                            body: post.body ?? "No Body",
                            id: post.id ?? 1,
                          ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CircleAvatar(
                            radius: 30,
                            backgroundImage:
                                AssetImage("assets/images/profile.png"),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Boldtext(
                                  text: captalizeFirstLetter(
                                    post.title ?? "No Title",
                                  ),
                                  size: 16,
                                  color: Colors.black,
                                  textOverflow: TextOverflow.visible,
                                ),
                                const SizedBox(height: 4),
                                Lighttext(
                                  text: captalizeFirstLetter(
                                    post.body ?? "No Body",
                                  ),
                                  size: 12,
                                  color: Colors.indigoAccent[700]!,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "${post.id ?? 1}d",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.indigoAccent[700]!,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }

            return const Center(child: Text('No Data'));
          },
        ),
      ),
    );
  }
}
