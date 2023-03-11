import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:ngokraft/pages/Stats/top_donators.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:shimmer/shimmer.dart';

import '../../data_classes/GRdatabase.dart';
import '../../routes/mainRoutes.dart';
import 'donations.dart';

class DonationScreen extends StatefulWidget {
  DonationScreen({Key? key}) : super(key: key);

  @override
  State<DonationScreen> createState() => _DonationScreenState();
}

class _DonationScreenState extends State<DonationScreen> {
  int _sliding = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
        backgroundColor: Color(0xFF23262B),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Donations",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 26.sp,
                      fontWeight: FontWeight.bold)),
              InkWell(
                onTap: () =>
                    Navigator.pushNamed(context, RouteMe.refreshDonAnimation),
                child: Shimmer.fromColors(
                    highlightColor: const Color(0xFF00F9FF),
                    baseColor: const Color(0xFF0078FF),
                    child: Text(
                      "Top Donators",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                          fontSize: 15.sp),
                    )),
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            Center(
              child: fxCupertinoSlidingWidget(),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    physics: AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics()
                    ),
                    child: Column(
                      children: [
                        crisisCards(),
                        crisisCards(),
                        
                        
                      ],
                    ),
                  ),
                  Container(
                    child: Center(
                      child: Donations(),
                    ),
                  ),
                ],
                onPageChanged: (int pageIndex) {
                  setState(() {
                    _sliding = pageIndex;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  fxCupertinoSlidingWidget() {
    return CupertinoSlidingSegmentedControl(
      backgroundColor: const Color(0xFF23262B),
      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      thumbColor: Colors.pink.withOpacity(0.6),
      children: {
        0: Text(
          "Crisis",
          style: GoogleFonts.nunito(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        1: Text(
          "NGO / Organisations",
          style: GoogleFonts.nunito(fontWeight: FontWeight.w800, fontSize: 13),
        ),
      },
      groupValue: _sliding,
      onValueChanged: (int? newValue) {
        setState(() {
          _sliding = newValue!;
          _pageController.animateToPage(
            _sliding,
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        });
      },
    );
  }
}

class crisisCards extends StatelessWidget {
  const crisisCards({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: 20.h, horizontal: 0.w),
      child: Container(
        height: 550.h,
        width: 330.w,
        decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(25)),
        child: Stack(children: [
          Container(
            height: 280,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(borderRadius: BorderRadius.only(topLeft: Radius.circular(25),topRight: Radius.circular(25),bottomRight: Radius.circular(10),bottomLeft: Radius.circular(10))),
            child: Image.asset("assets/SYRIA-jumbo.webp",fit: BoxFit.cover,),
          ),
          Container(
            height: 280,
            decoration: BoxDecoration(color: Colors.black.withOpacity(0.5),borderRadius: BorderRadius.only(topLeft: Radius.circular(25),topRight: Radius.circular(25),bottomRight: Radius.circular(10),bottomLeft: Radius.circular(10))),
          ),
          Positioned(
            top: 488.h,
            left: 190.w,
            child: Container(
              width: 140.w,
              height: 63.h,
              decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(25),
                      topLeft: Radius.circular(0))),
              child: Center(
                  child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 10.w, vertical: 10.h),
                child: Text(
                  "Donate Now",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFFBDC),
                      fontSize: 16.sp),
                ),
              )),
            ),
          ),
          Positioned(
            top: 485,
            left: 0,
            child: SizedBox(
              width: 190,
              height: 65,
              child: ListView(
                physics: const NeverScrollableScrollPhysics(),
                reverse: true,
                children: <Widget>[
                  TextFormField(
                    decoration: InputDecoration(
                        label: Text(
                          "Earthquake Relief Fund",
                          style: const TextStyle(fontSize: 14),
                        ),
                        hintText: ("₹1000"),
                        border:  OutlineInputBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(0),
                            topRight: Radius.circular(0),
                            bottomRight: Radius.circular(0),
                            bottomLeft: Radius.circular(20),
                          ),
                          borderSide: BorderSide(color: Colors.white.withOpacity(0.1))
                        )),
                    keyboardType: TextInputType.number,
                    expands: false,
                  ),
                ].reversed.toList(),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 16.w, vertical: 10.h),
                child: Text(
                  "From 16 January 2022",
                  style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w800,
                      fontSize: 16.sp),
                ),
              ),
              Container(
                  child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 14.w, vertical: 10.h),
                child: Text(
                  "Turkey and Syria Earthquake Relief Fund",
                  overflow: TextOverflow.ellipsis,
                  maxLines: 3,
                  style: GoogleFonts.poppins(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFFFFBDC),
                  ),
                ),
              )),

              LinearPercentIndicator(
                lineHeight: 10.h,
                animation: true,
                animationDuration: 1000,
                width: 330.w,
                progressColor: Colors.pinkAccent,
                backgroundColor:
                    Colors.white.withOpacity(0.2),
                percent: 0.8,
                barRadius: Radius.circular(3),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 10, vertical: 0),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$ 35720",
                      style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white
                              .withOpacity(0.9)),
                    ),
                    Text(
                      "\$ 480000",
                      style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white
                              .withOpacity(0.9)),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    child: Container(
                        child: Row(
                      children: [
                        Icon(
                          CupertinoIcons.person_3_fill,
                          size: 25,
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Text(
                          "Donors - 1826",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        )
                      ],
                    )),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    child: Text(
                      "Last Donated -",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 18),
                    ),
                  ),
                  Container(
                      decoration: BoxDecoration(
                          color: Color(0xFF3D424B)
                              .withOpacity(0.8),
                          borderRadius:
                              BorderRadius.circular(20)),
                      height: 159,
                      width: double.infinity,
                      child: ListView.builder(
                          itemCount:
                              5, // Set the minimum number of tiles to 5
                          itemBuilder:
                              (BuildContext context,
                                  int index) {
                            return ListTile(
                              title: Text(
                                grlist[index].name,
                                style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight:
                                        FontWeight.w600,color: Colors.white.withOpacity(0.9)),
                              ),
                              leading: CircleAvatar(
                                backgroundColor: Colors.grey
                                    .withOpacity(0.5),
                                backgroundImage: AssetImage(
                                    grlist[index].logo),
                                radius: 24,
                              ),
                              subtitle: Text(grlist[index].dateTime,style: GoogleFonts.poppins(color:Colors.white.withOpacity(0.5)),),
                            );
                          })
                  ),
                ],
              )
            ],
          ),
          Positioned(
              top: 14.h,
              left: 282.w,
              child: Container(
                  height: 20.h,
                  child: Lottie.asset("assets/live.json"))),
        ]),
      ),
    );
  }
}
