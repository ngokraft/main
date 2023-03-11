import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../subPages/gallery.dart';

class Profile extends StatefulWidget {
  Profile({Key? key}) : super(key: key);

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> with SingleTickerProviderStateMixin{
  late TabController _tabController;
  bool _showContent = false;
  late ScrollController _scrollController;
  bool _isScrolled = false;
  double _circleAvatarRadius = 33.0;


  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      if (_scrollController.offset > 58 && !_isScrolled) {
        setState(() {
          _circleAvatarRadius = 25.0;
          _isScrolled = true;
          _showContent = true;
        });
      } else if (_scrollController.offset <= 58 && _isScrolled) {
        setState(() {
          _circleAvatarRadius = 33.0;
          _isScrolled = false;
          _showContent = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.black,
          body: CustomScrollView(
            controller: _scrollController,
            physics: BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: <Widget>[
              SliverAppBar(
                backgroundColor: Colors.transparent,
                automaticallyImplyLeading: false,
                elevation: 0,
                pinned: true,
                stretch: true,
                floating: true,
                centerTitle: false,
                expandedHeight: 150,
                flexibleSpace: FlexibleSpaceBar(
                  stretchModes: [
                    StretchMode.blurBackground,
                    StretchMode.zoomBackground,
                    StretchMode.fadeTitle
                  ],
                  background: Image.asset(
                    "assets/noplanetB.jpg",
                    fit: BoxFit.cover,
                  ),
                  collapseMode: CollapseMode.parallax,
                ),
                title: _showContent
                    ? BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                        child: Opacity(
                            opacity: 0.5,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Narendra Modi",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: GoogleFonts.figtree(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 19,
                                      color: Colors.white.withOpacity(0.9)),
                                ),
                                Text('Your Title',
                                    style: TextStyle(
                                      fontSize: 28.0,
                                      fontWeight: FontWeight.bold,
                                    )),
                              ],
                            )))
                    : null,
              ),
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          AnimatedContainer(
                            duration: Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                            child: CircleAvatar(
                              backgroundColor: Colors.white.withOpacity(0.3),
                              radius: _circleAvatarRadius,
                              backgroundImage: AssetImage("assets/rahul-saxena.jpg"),
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Container(
                            width: 180,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Rahul Saksena",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                  style: GoogleFonts.figtree(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 19,
                                      color: Colors.white.withOpacity(0.9)),
                                ),
                                Text(
                                  "@rahulsaksena",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: GoogleFonts.nunito(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      color: Colors.white.withOpacity(0.5)),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 80.w,
                            height: 28.h,
                            decoration: BoxDecoration(
                                color: Colors.blueAccent,
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                                child: Text(
                              "Follow",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600, fontSize: 12.sp),
                            )),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                              width: 340,
                              child: Text(
                                "Engineer From Profession, Trying to help different society and NGOs by volunteering them. I promote humanity equality 🌿🌿☘️",
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.nunito(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white.withOpacity(1)),
                              )),
                          SizedBox(height: 5),
                          Container(
                              child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 1),
                            child: Row(
                              children: [
                                Text(
                                  "Social-Worker",
                                  style: GoogleFonts.nunito(
                                      fontSize: 14,
                                      color: Colors.white.withOpacity(0.8)),
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Container(
                                  width: 18,
                                  child: Image.asset("assets/suitcase.png"),
                                )
                              ],
                            ),
                          )),
                          Text(
                            "Joined 29 April 2022",
                            style: GoogleFonts.nunito(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.8)),
                          ),
                          SizedBox(height: 12,),
                          Row(
                            children: [
                              Text(
                                "Followers ",
                                style: GoogleFonts.nunito(
                                    fontSize: 16.5,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "29600",
                                style: GoogleFonts.nunito(
                                    fontSize: 16.5, color: Colors.white),
                              ),
                            ],
                          ),Row(
                            children: [
                              Text(
                                "Donated ",
                                style: GoogleFonts.nunito(
                                    fontSize: 16.5,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "\$480",
                                style: GoogleFonts.nunito(
                                    fontSize: 16.5, color: Colors.white),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Currently Volunteering - ",
                                style: GoogleFonts.nunito(
                                    fontSize: 15,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "Environmental USAEP Organisation Europe",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: GoogleFonts.nunito(
                                    fontSize: 13.3, color: Colors.white),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    TabBar(
                        controller: _tabController,
                        dividerColor: Colors.white,
                        // indicator: BoxDecoration(borderRadius: BorderRadius.circular(3),color: Color(0xFFF6F3DE),),
                        physics: const BouncingScrollPhysics(),
                        indicatorSize: TabBarIndicatorSize.label,
                        indicatorColor: const Color(0xFFF6F3DE),
                        isScrollable: true,
                        labelColor: const Color(0xFFF6F3DE),
                        tabs: const [
                          Tab(
                            text: 'About',
                          ),
                          Tab(
                            text: 'Gallery',
                          )
                        ]),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
