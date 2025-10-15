import 'package:assignment/bloc/bottomnav/bottom_nav_bloc.dart';
import 'package:assignment/bloc/bottomnav/bottom_nav_event.dart';
import 'package:assignment/bloc/bottomnav/bottom_nav_state.dart';
import 'package:assignment/view/home_page_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = const [
      HomePageList(),
      // Future pages (Search, Add, Favorite, Profile) static abhi ke liye..........//
      Center(child: Text('Search Page')),
      Center(child: Text('Post Page')),
      Center(child: Text('Favorite Page')),
      Center(child: Text('Profile Page')),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomNavBloc, BottomNavState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: _pages[state.index],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: state.index,
            onTap: (selectedIndex) {
              context.read<BottomNavBloc>().add(TabChanged(selectedIndex));
            },
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.black,
            unselectedItemColor: Colors.grey,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
              BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
              BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: ''),
              BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
              BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
            ],
          ),
        );
      },
    );
  }
}
