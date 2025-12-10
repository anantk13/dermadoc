import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sih/ui/ui_constants.dart';

import '../home/home_screen.dart';
import '../nearby/nearby_screen.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({
    super.key,
  });

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  void scrollListener() {}

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const List<Widget> screens = [
      HomeScreen(),
      Scaffold(),
      NearbyScreen(),
    ];
    return Scaffold(
      backgroundColor: bgColor,
      extendBody: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ImageFiltered(
          //     imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
          //     child: SvgPicture.asset("assets/BG.svg")),
          Image.asset("assets/BG.png", fit: BoxFit.cover),
          Scaffold(
            extendBody: true,
            bottomNavigationBar: _buildBottomNavbar(),
            body: PageView(
              physics: const NeverScrollableScrollPhysics(),
              controller: _pageController,
              children: screens,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavbar() {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: BottomNavigationBar(
          enableFeedback: true,
          selectedFontSize: 14,
          unselectedFontSize: 14,
          iconSize: 26,
          unselectedItemColor: unselectedItemColor,
          backgroundColor: bgColor.withOpacity(0.9),
          elevation: 0,
          currentIndex: currentIndex,
          selectedItemColor: iconColor,
          items: const [
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(top: 6),
                child: Icon(Iconsax.home),
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(top: 6),
                child: Icon(Iconsax.book),
              ),
              label: "Encyclopedia",
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(top: 6),
                child: Icon(Iconsax.map),
              ),
              label: "Nearby",
            ),
          ],
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
            _pageController.jumpToPage(
              value,
            );
          },
        ),
      ),
    );
  }
}
