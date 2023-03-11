import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ngokraft/pages/Donation/donations.dart';
import 'package:ngokraft/pages/Stats/shimmer_top_donators.dart';
import 'package:ngokraft/routes/bottomNav.dart';
import 'package:ngokraft/routes/mainRoutes.dart';
import 'package:shimmer/shimmer.dart';
import '../../data_classes/GRdatabase.dart';

class TopDonorApp extends StatefulWidget {
  const TopDonorApp({Key? key, this.dense, this.visualDensity})
      : super(key: key);

  final bool? dense;
  final VisualDensity? visualDensity;

  @override
  State<TopDonorApp> createState() => _TopDonorState();
}

bool isLoading = true;
List<GRstack> grstack = List.of(stacks);
List<GRlist> grlist = List.of(lists);
Color topColor = Colors.lightGreenAccent;

class _TopDonorState extends State<TopDonorApp> {
  Future<dynamic> refresh() async {
    setState(() {
      const DonAnimation();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Scaffold(
          backgroundColor: const Color(0xfff171717),
          body: Visibility(
            visible: isLoading,
            replacement: const Center(child: DonAnimation()),
            child: RefreshIndicator(
              onRefresh: refresh,
              child: CustomScrollView(
                physics: BouncingScrollPhysics(parent: BouncingScrollPhysics()),
                slivers: [
                  SliverAppBar(
                    automaticallyImplyLeading: true,
                    shadowColor: Colors.transparent,
                    backgroundColor: const Color(0xfff171717),
                    title: Row(
                      children: [
                        InkWell(
                          child: Icon(
                            CupertinoIcons.back,
                            size: 28.sp,
                            color: Colors.white.withOpacity(0.8),
                          ),
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => NavBar()));
                          },
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Shimmer.fromColors(
                          baseColor: Colors.yellowAccent,
                          highlightColor: Colors.pinkAccent,
                          child: Text(
                            "Global Ranks",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    elevation: 0,
                    expandedHeight: 25.h,
                    pinned: false,
                    floating: true,
                    snap: true,
                    flexibleSpace: const FlexibleSpaceBar(
                      stretchModes: [StretchMode.blurBackground],
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: 10.w, vertical: 20.h),
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 0.h),
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height / 5,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          gradient: const LinearGradient(
                            begin: Alignment.bottomLeft,
                            end: Alignment.topRight,
                            colors: [
                              Colors.yellow,
                              Colors.lightGreen,
                              Colors.blue,
                              Colors.pinkAccent,
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xfffFCDBCA).withOpacity(0.15),
                              spreadRadius: 5.r,
                              blurRadius: 3.r,
                              offset: const Offset(0, 0),
                            ),
                          ]),
                      child: ListView.builder(
                          itemCount: grstack.length,
                          itemBuilder: (BuildContext context, int index) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SingleChildScrollView(
                                  physics: const NeverScrollableScrollPhysics(),
                                  child: ListTile(
                                    minVerticalPadding: 0,
                                    contentPadding: EdgeInsets.symmetric(
                                        vertical: 0.h, horizontal: 0.w),
                                    visualDensity: VisualDensity(
                                        horizontal: 0.w, vertical: -4.h),
                                    leading: Text(
                                      'Global Rank ${grstack[index].rank}',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    trailing: const Icon(
                                      Icons.security,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ),
                                Text(
                                  'Your Donated Amount',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  "₹${grstack[index].donatedAmount}",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 30.sp,
                                      fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  "Last donated on ",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  grstack[index].lstDonated,
                                ),
                                SizedBox(
                                  height: 20.h,
                                )
                              ],
                            );
                          }),
                    ),
                  ),
                  SliverPadding(
                    padding:
                        EdgeInsets.only(left: 20.w, right: 20.w, top: 20.h),
                    sliver: SliverToBoxAdapter(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Top Donators",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 21.sp,
                                fontWeight: FontWeight.w600),
                          ),
                          InkWell(
                            onTap: () => RouteMe.refreshDonAnimation,
                            child: Text(
                              "Refresh",
                              style: TextStyle(
                                color: Colors.blueAccent,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (BuildContext context, int index) {
                        grlist.sort((b, a) => b.amount.compareTo(a.amount));
                        grlist = grlist.reversed.toList();

                        return GestureDetector(
                          child: Card(
                            margin: const EdgeInsets.all(5),
                            child: ListTile(
                              tileColor: const Color(0xFF181818),
                              leading: CircleAvatar(
                                backgroundColor: Colors.grey,
                                backgroundImage: AssetImage(grlist[index].logo),
                                radius: 27.r,
                              ),
                              title: ((index) == 0 ||
                                      (index + 1) == 2 ||
                                      (index + 1) == 3)
                                  ? Shimmer.fromColors(
                                      baseColor: Colors.white,
                                      highlightColor: const Color(0xFFEB8000),
                                      child: Text(grlist[index].name,
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 19.sp,
                                              fontWeight: FontWeight.w600)),
                                    )
                                  : Text(grlist[index].name,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 19.sp,
                                          fontWeight: FontWeight.w600)),
                              subtitle: Text(grlist[index].dateTime,
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 14.sp)),
                              trailing: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 0.h, horizontal: 5.w),
                                child: Column(
                                  children: [
                                    Text(
                                      "₹${grlist[index].amount}",
                                      style: TextStyle(
                                          color: Color.fromARGB(
                                              1000, 207, 205, 193),
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    CircleAvatar(
                                      radius: 10.r,
                                      backgroundColor: ((index) == 0 ||
                                              (index + 1) == 2 ||
                                              (index + 1) == 3)
                                          ? Colors.blue
                                          : Colors.white,
                                      child: Text(
                                        "${index + 1}",
                                        style: TextStyle(
                                            color: ((index) == 0 ||
                                                    (index + 1) == 2 ||
                                                    (index + 1) == 3)
                                                ? Colors.white
                                                : Colors.black),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      childCount: grlist.length,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
