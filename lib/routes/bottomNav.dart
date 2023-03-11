import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ngokraft/pages/Profile/profilePage.dart';
import '../pages/Donation/donationScreen.dart';
import '../pages/GSphere/reels.dart';
import '../pages/Home/HomeScreen.dart';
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
    DonationScreen(),
    communityScreen(),
    Profile(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
            indicatorColor: Colors.pink.withOpacity(0.0),
            labelTextStyle: MaterialStateProperty.all(GoogleFonts.poppins(
                fontWeight: FontWeight.w600, fontSize: 13))),
        child: NavigationBar(
          animationDuration: Duration(seconds: 1),
          height: 60,
          backgroundColor: Color(0xFF1F2022),
          selectedIndex: index,
          onDestinationSelected: (index) => setState(() => this.index = index),
          destinations:  [
            NavigationDestination(
              icon: Icon(Icons.home_outlined,size: 28.sp,color: Color(0xFFFFFBDC),),
              label: 'Home',
              selectedIcon: Icon(Icons.home_filled,size: 32.sp,color: Colors.lightGreen,),
            ),
            NavigationDestination(
              icon: Icon(Icons.chrome_reader_mode_outlined,size: 28.sp,color: Color(0xFFFFFBDC),),
              label: 'News',
              selectedIcon: Icon(Icons.chrome_reader_mode,size: 32.sp,color: Colors.blueAccent,),
            ),
            NavigationDestination(
              icon: Icon(Icons.handshake_outlined,size: 28.sp,color: Color(0xFFFFFBDC),),
              label: 'Donate',
              selectedIcon: Icon(Icons.handshake_rounded,size: 32.sp,color: Colors.redAccent,),
            ),
            NavigationDestination(
              icon: Icon(Icons.eco_outlined,size: 28.sp,color: Color(0xFFFFFBDC),),
              label: 'Events',
              selectedIcon: Icon(Icons.eco_rounded,size: 32.sp,color: Colors.green,)
            ),
            NavigationDestination(
              icon: Icon(Icons.person_2_outlined,size: 28.sp,color: Color(0xFFFFFBDC),),
              label: 'Profile',
              selectedIcon: Icon(Icons.person,size: 32.sp,color: Colors.pink,),
            ),
          ],
        ),
      ),
    );
  }
}
