import 'package:assignment/bloc/bottomnav/bottom_nav_bloc.dart';
import 'package:assignment/bloc/comment/comment_bloc.dart';
import 'package:assignment/bloc/post/post_bloc.dart';
import 'package:assignment/data/post_api.dart';
import 'package:assignment/view/bottom_nav_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
         BlocProvider(create: (_)=> BottomNavBloc()),
        BlocProvider(create: (_)=> PostBloc(PostApi())),
        BlocProvider(create: (_)=> CommentsBloc()),
      ],
      child: MaterialApp(
        title: 'Assignment',
        debugShowCheckedModeBanner: false,
        
        home:  BottomNavScreen(),
      ),
    );
  }
}
