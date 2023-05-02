import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:flutter_screenutil/flutter_screenutil.dart';
=======
>>>>>>> origin/master
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:marquee/marquee.dart';
import 'package:shimmer/shimmer.dart';
<<<<<<< HEAD
=======
import '../../../extraComponents/data.dart';
>>>>>>> origin/master

class communityScreen extends StatefulWidget {
  communityScreen({super.key});
  @override
  _communityScreenState createState() => _communityScreenState();
}

class _communityScreenState extends State<communityScreen>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.black,
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            scrollDirection: Axis.vertical,
            child: Column(
<<<<<<< HEAD
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 30.h
                  ),
=======
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width * 0.03,
                      vertical: MediaQuery.of(context).size.height * 0.03),
>>>>>>> origin/master
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            "Currently Happening",
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w800,
<<<<<<< HEAD
                                fontSize: 25.sp),
=======
                                fontSize:
                                    MediaQuery.of(context).size.height * 0.03),
>>>>>>> origin/master
                          ),
                        ],
                      ),
                      Container(
                        child: GestureDetector(
                          onTap: () {},
                          child: Row(
                            children: [
                              Text(
                                "Nearby Location",
                                style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
<<<<<<< HEAD
                                    fontSize: 18.sp,
                                    color: Colors.white.withOpacity(0.5)),
                              ),
                               SizedBox(
                                width: 5.w,
                              ),
                               Icon(
                                CupertinoIcons.arrow_right,
                                size: 21.sp,
=======
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.02,
                                    color: Colors.white.withOpacity(0.5)),
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                               Icon(
                                CupertinoIcons.arrow_right,
                                size: MediaQuery.of(context).size.height*0.025,
>>>>>>> origin/master
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
<<<<<<< HEAD
                  height: 0.h,
                ),
                liveStack(context),
                SizedBox(height: 20.h,),
                upcomingStack(context),
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 15.w,vertical: 30.h),
                  child: Container(
                    alignment: Alignment.bottomLeft,
                    child: Text("Global  Happening",style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w700,
                        fontSize: 28.sp),),
                  ),
                ),
                globalStack(context),
=======
                  height: MediaQuery.of(context).size.height * 0.04,
                ),
                Stack(children: [
                  Container(
                    height: MediaQuery.of(context).size.height * 0.5,
                    width: MediaQuery.of(context).size.width * 0.94,
                    decoration: BoxDecoration(
                        gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFFFF4266), Color(0xFFFF6C88)]),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFF05672).withOpacity(0.2),
                            spreadRadius: 15,
                            blurRadius: 15,
                            offset: const Offset(0, 1),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(25)),
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical:
                                  MediaQuery.of(context).size.height * 0.01,
                              horizontal:
                                  MediaQuery.of(context).size.width * 0.04),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Shimmer.fromColors(
                                    baseColor: Color(0xFFFFFFFF),
                                    highlightColor: Color(0xFFFFE2EB),
                                    child: Text(
                                      "Upcoming",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFFFFFFF),
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.04),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 1,
                                  ),
                                  Container(
                                      height: 30,
                                      width: 40,
                                      child:
                                          Lottie.asset("assets/upcoming.json")),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    "12 April 2023 to 29 April 2023",
                                    style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFFFFFFF),
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.02),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: MediaQuery.of(context).size.height * 0.28,
                          width: MediaQuery.of(context).size.width * 1,
                          decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(25),
                                topRight: Radius.circular(25),
                                bottomRight: Radius.circular(25),
                                bottomLeft: Radius.circular(25),
                              )),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal:
                                            MediaQuery.of(context).size.width *
                                                0.03,
                                        vertical:
                                            MediaQuery.of(context).size.height *
                                                0.01),
                                    child:  CircleAvatar(
                                      backgroundColor: Colors.white,
                                      radius: MediaQuery.of(context).size.width*0.085,
                                    ),
                                  ),
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width * 0.7,
                                    height:
                                        MediaQuery.of(context).size.width * 0.2,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.04,
                                        ),
                                        SingleChildScrollView(
                                          scrollDirection: Axis.vertical,
                                          child: Column(
                                            children: [
                                              Text(
                                                "Govind Nagar Kotdwara nearby Pani ki Tanki Rajive Industries 246149",
                                                style: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w600,
                                                    color: Color(0xFFFFFFFF),
                                                    fontSize: MediaQuery.of(context)
                                                            .size
                                                            .height *
                                                        0.015),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              Container(
                                height: MediaQuery.of(context).size.width*0.43,
                                width: MediaQuery.of(context).size.width * 1,
                                decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.8),
                                    borderRadius: BorderRadius.circular(5)),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: MediaQuery.of(context).size.width*0.03, vertical: MediaQuery.of(context).size.width*0.005),
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Description",
                                          style: GoogleFonts.poppins(
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFFFF4266),
                                              fontSize: MediaQuery.of(context).size.height*0.02),
                                        ),
                                        Text(
                                            "When violence occurs within a big umbrella of a much larger non-violent movement, it can sometimes have the effect of creating the disruption and the pressure to do something about the protests. But theres this bigger, non-violent group thats seen.",
                                            style: GoogleFonts.figtree(
                                              color: Color(0xFF0C0908),
                                              fontSize: MediaQuery.of(context).size.height*0.020
                                            ),
                                            overflow: TextOverflow.fade),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    CupertinoIcons.person_3_fill,
                                    size: 25,
                                  ),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Text(
                                    "468",
                                    style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFFFFFFF),
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.018),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(vertical: 3),
                                child: Container(
                                  width: 100,
                                  height: 35,
                                  decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.9),
                                      borderRadius: BorderRadius.circular(35)),
                                  child: Center(
                                    child: Text(
                                      "Join",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFFF4266),
                                          fontSize: 15),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                      top: 0,
                      left: MediaQuery.of(context).size.height*0.11,
                      right: MediaQuery.of(context).size.width*0.03,
                      bottom: MediaQuery.of(context).size.height*0.225,
                      child: Container(
                          child: buildAnimatedText(
                              "Climate Action Protests Gathering"))),
                ]),
>>>>>>> origin/master
              ],
            ),
          ),
        ),
      ),
    );
  }

<<<<<<< HEAD
  Stack globalStack(BuildContext context) {
    return Stack(
        children: [
          Container(
            height: 380.h,
            width: 348.w,
            decoration: BoxDecoration(
                gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.blue, Colors.lightBlue]),
                boxShadow: [
                  BoxShadow(
                    color:  Colors.green.withOpacity(0.2),
                    spreadRadius: 10,
                    blurRadius: 15,
                    offset: const Offset(0, 1),
                  ),
                ],
                borderRadius: BorderRadius.circular(25)),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: 4.h,
                      horizontal: 17.w),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Shimmer.fromColors(
                            baseColor: Color(0xFFFFFFFF),
                            highlightColor: Color(0xFFFFE2EB),
                            child: Text(
                              "Live",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFFFFFFF),
                                  fontSize: 28.sp),
                            ),
                          ),
                          SizedBox(
                            width: 1.w,
                          ),
                          Container(
                              height: 40.h,
                              width: 40.w,
                              child:
                              Lottie.asset("assets/live.json")),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            "12 April 2023 to 29 April 2023",
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFFFFFF),
                                fontSize:15.sp),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 244.h,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                        bottomRight: Radius.circular(25),
                        bottomLeft: Radius.circular(25),
                      )),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal:
                                12.w,
                                vertical:
                                10.h),
                            child:  CircleAvatar(
                              backgroundColor: Colors.white,
                              radius: 30.r,
                            ),
                          ),
                          SizedBox(
                            width:
                            252.w,
                            height:73.h,
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 32.h,
                                ),
                                SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: Column(
                                    children: [
                                      Text(
                                        "Govind Nagar Kotdwara nearby Pani ki Tanki Rajive Industries 246149",
                                        style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFFFFFFFF),
                                            fontSize: 11.sp),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                      Container(
                        height: 155.h,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(5)),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 15.w, vertical: 3.h),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Description",
                                  style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFFF4266),
                                      fontSize: 16.sp),
                                ),
                                Text(
                                    "When violence occurs within a big umbrella of a much larger non-violent movement, it can sometimes have the effect of creating the disruption and the pressure to do something about the protests. But theres this bigger, non-violent group thats seen.",
                                    style: GoogleFonts.figtree(
                                        color: Color(0xFF0C0908),
                                        fontSize: 15.sp
                                    ),
                                    overflow: TextOverflow.fade),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding:  EdgeInsets.symmetric(
                      horizontal: 5.w, vertical: 0.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 10.w,),
                          Icon(
                            CupertinoIcons.person_3_fill,
                            size: 25.sp,
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text(
                            "468",
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFFFFFF),
                                fontSize:15.sp),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.h,horizontal: 0.w),
                        child: Container(
                          width: 100.w,
                          height: 35.h,
                          decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(35)),
                          child: Center(
                            child: Text(
                              "Join",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFFF4266),
                                  fontSize: 15.sp),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
              top: 0.h,
              left: 83.w,
              right: 16.w,
              bottom: 162.h,
              child: Container(
                  child: buildAnimatedText(
                      "Climate Action Protests Gathering"))),
        ]);
  }

  Stack liveStack(BuildContext context) {
    return Stack(
        children: [
          Container(
            height: 380.h,
            width: 348.w,
            decoration: BoxDecoration(
                gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.green, Colors.yellow]),
                boxShadow: [
                  BoxShadow(
                    color:  Colors.green.withOpacity(0.2),
                    spreadRadius: 10.r,
                    blurRadius: 15.r,
                    offset: const Offset(0, 1),
                  ),
                ],
                borderRadius: BorderRadius.circular(25)),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                      vertical:8.h,
                      horizontal:15.w),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Shimmer.fromColors(
                            baseColor: Color(0xFFFFFFFF),
                            highlightColor: Color(0xFFFFE2EB),
                            child: Text(
                              "Live",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFFFFFFF),
                                  fontSize: 28.sp),
                            ),
                          ),
                          SizedBox(
                            width: 1,
                          ),
                          Container(
                              height: 40.h,
                              width: 40.w,
                              child:
                              Lottie.asset("assets/live.json")),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            "12 April 2023 to 29 April 2023",
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFFFFFF),
                                fontSize:15.sp),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 244.h,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                        bottomRight: Radius.circular(25),
                        bottomLeft: Radius.circular(25),
                      )),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal:
                                12.w,
                                vertical:
                                10.h),
                            child:  CircleAvatar(
                              backgroundColor: Colors.white,
                              radius: 30.r,
                            ),
                          ),
                          SizedBox(
                            width:
                            252.w,
                            height:73.h,
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 32.h,
                                ),
                                SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: Column(
                                    children: [
                                      Text(
                                        "Near Big City hall, Master Street 246149, Townhall 5, Dehradun",
                                        style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFFFFFFFF),
                                            fontSize: 11.sp),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                      Container(
                        height: 155.h,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(5)),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 15.w, vertical: 3.h),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Description",
                                  style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFFF4266),
                                      fontSize: 16.sp),
                                ),
                                Text(
                                    "When violence occurs within a big umbrella of a much larger non-violent movement, it can sometimes have the effect of creating the disruption and the pressure to do something about the protests. But theres this bigger, non-violent group thats seen.",
                                    style: GoogleFonts.figtree(
                                        color: Color(0xFF0C0908),
                                        fontSize: 15.sp
                                    ),
                                    overflow: TextOverflow.fade),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding:  EdgeInsets.symmetric(
                      horizontal: 5.w, vertical: 0.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 10.w,),
                          Icon(
                            CupertinoIcons.person_3_fill,
                            size: 25.sp,
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text(
                            "468",
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFFFFFF),
                                fontSize:15.sp),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.h,horizontal: 0.w),
                        child: Container(
                          width: 100.w,
                          height: 35.h,
                          decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(35)),
                          child: Center(
                            child: Text(
                              "Join",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFFF4266),
                                  fontSize: 15.sp),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
              top: 0.h,
              left: 83.w,
              right: 16.w,
              bottom: 162.h,
              child: Container(
                  child: buildAnimatedText(
                      "Climate Action Protests Gathering"))),
        ]);
  }





  Stack upcomingStack(BuildContext context) {
    return Stack(
                  children: [
                Container(
                  height: 380.h,
                  width: 348.w,
                  decoration: BoxDecoration(
                      gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFFFF4266), Color(0xFFFF6C88)]),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFF05672).withOpacity(0.2),
                          spreadRadius: 10.r,
                          blurRadius: 15.r,
                          offset: const Offset(0, 1),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(25)),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                            vertical:
                                MediaQuery.of(context).size.height * 0.01,
                            horizontal:
                                MediaQuery.of(context).size.width * 0.04),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Shimmer.fromColors(
                                  baseColor: Color(0xFFFFFFFF),
                                  highlightColor: Color(0xFFFFE2EB),
                                  child: Text(
                                    "Upcoming",
                                    style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFFFFFFF),
                                        fontSize: 28.sp),
                                  ),
                                ),
                                SizedBox(
                                  width: 1.w,
                                ),
                                Container(
                                    height: 40.h,
                                    width: 40.w,
                                    child:
                                        Lottie.asset("assets/upcoming.json")),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "12 April 2023 to 29 April 2023",
                                  style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFFFFFFF),
                                      fontSize:15.sp),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 244.h,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(25),
                              topRight: Radius.circular(25),
                              bottomRight: Radius.circular(25),
                              bottomLeft: Radius.circular(25),
                            )),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal:
                                          12.w,
                                      vertical:
                                          10.h),
                                  child:  CircleAvatar(
                                    backgroundColor: Colors.white,
                                    radius: 30.r,
                                  ),
                                ),
                                SizedBox(
                                  width:
                                      252.w,
                                  height:73.h,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 32.h,
                                      ),
                                      SingleChildScrollView(
                                        scrollDirection: Axis.vertical,
                                        child: Column(
                                          children: [
                                            Text(
                                              "Govind Nagar Kotdwara nearby Pani ki Tanki Rajive Industries 246149",
                                              style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w600,
                                                  color: Color(0xFFFFFFFF),
                                                  fontSize: 11.sp),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            Container(
                              height: 155.h,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.8),
                                  borderRadius: BorderRadius.circular(5)),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 15.w, vertical: 3.h),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Description",
                                        style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFFFF4266),
                                            fontSize: 16.sp),
                                      ),
                                      Text(
                                          "When violence occurs within a big umbrella of a much larger non-violent movement, it can sometimes have the effect of creating the disruption and the pressure to do something about the protests. But theres this bigger, non-violent group thats seen.",
                                          style: GoogleFonts.figtree(
                                            color: Color(0xFF0C0908),
                                            fontSize: 15.sp
                                          ),
                                          overflow: TextOverflow.fade),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding:  EdgeInsets.symmetric(
                            horizontal: 5.w, vertical: 0.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                SizedBox(width: 10.w,),
                                Icon(
                                  CupertinoIcons.person_3_fill,
                                  size: 25.sp,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  "468",
                                  style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFFFFFFF),
                                      fontSize:15.sp),
                                ),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 4.h,horizontal: 0.w),
                              child: Container(
                                width: 100.w,
                                height: 35.h,
                                decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.9),
                                    borderRadius: BorderRadius.circular(35)),
                                child: Center(
                                  child: Text(
                                    "Join",
                                    style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFFF4266),
                                        fontSize: 15.sp),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                    top: 0.h,
                    left: 83.w,
                    right: 16.w,
                    bottom: 162.h,
                    child: Container(
                        child: buildAnimatedText(
                            "Climate Action Protests Gathering"))),
              ]);
  }


  Widget buildAnimatedText(String text) => Marquee(
        text: text,
        style: GoogleFonts.poppins(fontWeight: FontWeight.w600,
            fontSize: 20.sp,
            color: Colors.white.withOpacity(0.9)),
        blankSpace: 80.w,
    velocity: 150,
    pauseAfterRound: Duration(seconds: 1),
    accelerationCurve: Curves.bounceIn,
=======
  Widget buildAnimatedText(String text) => Marquee(
        text: text,
        style: GoogleFonts.poppins(fontWeight: FontWeight.w600,
            fontSize: MediaQuery.of(context).size.height * 0.037,
            color: Colors.white.withOpacity(0.9)),
        blankSpace: 100,
    velocity: 150,
    pauseAfterRound: Duration(seconds: 1),
    accelerationCurve: Curves.bounceIn,
    startPadding: MediaQuery.of(context).size.height* 0.032,
>>>>>>> origin/master
      );
}
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
