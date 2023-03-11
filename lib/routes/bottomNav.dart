import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ngokraft/pages/Profile/profilePage.dart';

import '../pages/Donation/donations.dart';
import '../pages/GSphere/reels.dart';
import '../pages/Home/HomeScreen.dart';
import '../pages/Stats/top_donators.dart';
import '../pages/Community/comunity.dart';

class NavBar extends StatefulWidget {
  const NavBar({Key? key}) : super(key: key);

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int index = 0;
  final screens = [
    HomeScreen(),
    Reels(),
    Donations(),
    communityScreen(),
    Profile(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
            indicatorColor: Colors.pink.withOpacity(0.4),
            labelTextStyle: MaterialStateProperty.all(GoogleFonts.poppins(
                fontWeight: FontWeight.bold, fontSize: 12))),
        child: NavigationBar(
          animationDuration: Duration(seconds: 1),
          height: 60,
          backgroundColor: Colors.black,
          selectedIndex: index,
          onDestinationSelected: (index) => setState(() => this.index = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
              selectedIcon: Icon(Icons.home_filled),
            ),
            NavigationDestination(
              icon: Icon(Icons.chrome_reader_mode_outlined),
              label: 'News',
              selectedIcon: Icon(Icons.chrome_reader_mode),
            ),
            NavigationDestination(
              icon: Icon(Icons.handshake_outlined),
              label: 'Donate',
              selectedIcon: Icon(Icons.handshake_rounded),
            ),
            NavigationDestination(
              icon: Icon(Icons.stacked_line_chart_rounded),
              label: 'Stats',
              selectedIcon: Icon(Icons.query_stats),
            ),
            NavigationDestination(
              icon: Icon(Icons.person_2_outlined),
              label: 'Profile',
              selectedIcon: Icon(Icons.person),
            ),
          ],
        ),
      ),
    );
  }
}
