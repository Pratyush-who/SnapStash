import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:snapstash/screens/album.dart';
import 'package:snapstash/screens/gallery.dart';
import 'package:snapstash/screens/profile.dart';
import 'package:snapstash/theme/app_theme.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int _selectedIndex = 0;
  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  final List<Widget> _pages = [GalleryScreen(), AlbumScreen(), ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Image.asset('assets/images/logo.png'),
        title: const Text('SnapStash'),
        backgroundColor: AppColors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        index: _selectedIndex,
        height: 60,
        color: Colors.black,
        buttonBackgroundColor: AppColors.bluegrey,
        backgroundColor: AppColors.grey,
        animationCurve: Curves.easeOutCubic,
        animationDuration: const Duration(milliseconds: 600),
        items: <Widget>[
          Icon(FontAwesome.image, size: 30, color: Colors.white),
          Icon(Icons.photo_library, size: 30, color: Colors.white),
          Icon(Icons.person, size: 30, color: Colors.white),
        ],
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
