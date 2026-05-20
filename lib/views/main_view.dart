import 'package:flutter/material.dart';
import 'home_view.dart';
import 'favorite_view.dart';
import 'profile_view.dart';

class MainView extends StatefulWidget {
  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  int _index = 0;
  final List<Widget> _pages = [HomeView(), FavoriteView(), ProfileView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        selectedItemColor: Colors.blueAccent,
        onTap: (val) => setState(() => _index = val),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.movie_filter),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorite",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
