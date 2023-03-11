import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:ngokraft/data_classes/GRdatabase.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:animated_flip_counter/animated_flip_counter.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shimmer_container/shimmer_container.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  int index = 0;

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _con;
  late TextEditingController _textEditingController;
  int index = 0;
  late FixedExtentScrollController scrollController;

  int toggle = 0;

  bool isFollowedByMe = false;

  @override
  void initState() {
    scrollController = FixedExtentScrollController(initialItem: index);
    super.initState();
    _textEditingController = TextEditingController();
    _con = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 375),
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    textEditingController.dispose();
    super.dispose();
  }

  final urlImages = [
    "assets/welfareOne.jpg",
    "assets/welfareTwo.jpg",
    "assets/welfareThree.jpg",
    "assets/welfareFour.jpg",
    "assets/welfareFive.jpg"
  ];
  final List<String> items = [
    'Kenya',
    'India',
    'Cambodia',
    'Africa',
    'Nepal',
    'Bangladesh',
    'China',
    'UAE',
  ];

  String? selectedValue;
  final TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              Scaffold(
                backgroundColor: Colors.transparent,
                body: SingleChildScrollView(
                  physics: BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics()),
                  scrollDirection: Axis.vertical,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      header(),
                      buildTopScrolls,
                      categoryBoard(),
                      sortAndLocation(),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 5.h),
                        child: Column(
                          children: [
                            mainCards(),
                            mainCards(),
                            mainCards(),
                          ],
                        ),
                      ),
                      mainCardsLoading(),
                      Center(child: listEnded()),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 15.h),
                            child: Text(
                              "Trending Globally",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                fontSize: 23.sp,
                              ),
                            ),
                          ),
                          mainCards(),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container listEnded() {
    return Container(
      child: Text(
        "This List Has Ended",
        style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white.withOpacity(0.8),
            fontSize: 14.sp),
      ),
    );
  }

  Padding header() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            "NGOKRaft",
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w800,
                fontSize: 30.sp,
                color: Colors.white.withOpacity(0.8)),
          ),
          Container(
            height: 30.h,
            width: 30.w,
            child: Image.asset("assets/send (1).png"),
          )
        ],
      ),
    );
  }

  Padding categoryBoard() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.0.w, vertical: 5),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 0.w, vertical: 10.h),
                  child: Container(
                    width: 320,
                    child: Text(
                      hscat[index].categories,
                      style: GoogleFonts.nunito(
                          fontWeight: FontWeight.w800,
                          fontSize: 25.sp,
                          color: Colors.white.withOpacity(0.6)),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
          dataBoard(),
        ],
      ),
    );
  }

  Container dataBoard() {
    return Container(
        width: double.infinity,
        height: 70.h,
        decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(22)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              children: [
                AnimatedFlipCounter(
                  value: 85,
                  duration: const Duration(milliseconds: 500),
                  textStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 25.sp),
                ),
                Text(
                  "Krafts",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold, color: Colors.black,fontSize: 15.sp),
                )
              ],
            ),
            Column(
              children: [
                AnimatedFlipCounter(
                  value: 8066,
                  duration: const Duration(milliseconds: 500),
                  textStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 25.sp),
                ),
                Text(
                  "Volunteers",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold, color: Colors.black,fontSize: 15.sp),
                )
              ],
            ),
            Column(
              children: [
                AnimatedFlipCounter(
                  value: 10,
                  duration: const Duration(milliseconds: 500),
                  textStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 25.sp),
                ),
                Text(
                  "Cities",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold, color: Colors.black,fontSize: 15.sp),
                )
              ],
            )
          ],
        ));
  }

  SizedBox sortAndLocation() {
    return SizedBox(
      height: 50.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Container(
              width: 210.w,
              height: 40.h,
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(35)),
              child: Center(
                child: DropdownButtonHideUnderline(
                    child: DropdownButton2<String>(
                        isExpanded: true,
                        hint: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Text(
                            'Get NGOs Nearby',
                            style: GoogleFonts.poppins(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).hintColor,
                            ),
                          ),
                        ),
                        items: items
                            .map((item) => DropdownMenuItem(
                                  value: item,
                                  child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 5.h),
                                    child: Text(
                                      item,
                                      style: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          color: Theme.of(context).hintColor),
                                    ),
                                  ),
                                ))
                            .toList(),
                        value: selectedValue,
                        onChanged: (value) {
                          setState(() {
                            selectedValue = value as String;
                          });
                        },
                        buttonStyleData:  ButtonStyleData(
                          height: 40.h,
                          width: 200.w,
                        ),
                        dropdownStyleData: DropdownStyleData(
                          maxHeight: 200.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20)),
                        ),
                        menuItemStyleData: MenuItemStyleData(
                          height: 40.h,
                        ),
                        dropdownSearchData: DropdownSearchData(
                          searchController: textEditingController,
                          searchInnerWidgetHeight: 50.h,
                          searchInnerWidget: Container(
                            decoration: BoxDecoration(
                                color: Colors.brown.withOpacity(0.2)),
                            height: 50.h,
                            padding: EdgeInsets.only(
                              top: 8.h,
                              bottom: 4.h,
                              right: 8.w,
                              left: 8.w,
                            ),
                            child: TextFormField(
                              expands: true,
                              maxLines: null,
                              controller: textEditingController,
                              decoration: InputDecoration(
                                isDense: true,
                                contentPadding:  EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 8.h,
                                ),
                                hintText: 'Search Location',
                                hintStyle: GoogleFonts.poppins(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(context).hintColor),
                              ),
                            ),
                          ),
                          searchMatchFn: (item, searchValue) {
                            return (item.value
                                .toString()
                                .contains(searchValue));
                          },
                        ),
                        onMenuStateChange: (isOpen) {
                          if (!isOpen) {
                            textEditingController.clear();
                          }
                        })),
              ),
            ),
          ),
          DropdownButtonHideUnderline(
            child: DropdownButton2(
              customButton: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Container(
                  height: 30.h,
                  decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                            offset: Offset(0, 4),
                            blurRadius: 10,
                            color: Colors.black.withOpacity(0.4))
                      ],
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white.withOpacity(0.05),
                      border: Border.all(color: Colors.white.withOpacity(0.1))),
                  child: Center(
                      child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 0.h),
                    child: Row(
                      children: [
                        Container(
                            height: 15.h,
                            child: Image.asset("assets/settings.png")),
                        SizedBox(
                          width: 5.w,
                        ),
                        Text("Sort",style: GoogleFonts.poppins(fontWeight: FontWeight.w600,fontSize: 13.sp),),
                        SizedBox(
                          width: 5.w,
                        ),
                        Container(
                            height: 8.h,
                            child: Image.asset(
                                "assets/down-filled-triangular-arrow.png")),
                      ],
                    ),
                  )),
                ),
              ),
              items: [
                ...MenuItems.firstItems.map(
                  (item) => DropdownMenuItem<MenuItem>(
                    value: item,
                    child: MenuItems.buildItem(item),
                  ),
                ),
                const DropdownMenuItem<Divider>(
                    enabled: false, child: Divider()),
                ...MenuItems.secondItems.map(
                  (item) => DropdownMenuItem<MenuItem>(
                    value: item,
                    child: MenuItems.buildItem(item),
                  ),
                ),
              ],
              onChanged: (value) {
                MenuItems.onChanged(context, value as MenuItem);
              },
              dropdownStyleData: DropdownStyleData(
                width: 250.w,
                padding:  EdgeInsets.symmetric(vertical: 6.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 8,
                offset: const Offset(0, 8),
              ),
              menuItemStyleData: MenuItemStyleData(
                customHeights: [
                  ...List<double>.filled(MenuItems.firstItems.length, 48),
                  8,
                  ...List<double>.filled(MenuItems.secondItems.length, 48),
                ],
                padding:  EdgeInsets.only(left: 16.w, right: 16.w),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Center mainCards() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Column(
          children: [
            Stack(children: [
              Container(
                height: 300.h,
                width: 338.w,
                decoration: BoxDecoration(
                    color: Color(0xFF2A2B30).withOpacity(0.9),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                          offset: const Offset(0, 4),
                          blurRadius: 20,
                          color: Colors.black.withOpacity(0.4))
                    ]),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white.withOpacity(0.5),
                            radius: 25.r,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 0.h, horizontal: 4.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  child: Text(
                                    "Environmental USAEP Organisation Europe",
                                    style: GoogleFonts.nunito(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15.sp,
                                        color: Colors.white.withOpacity(0.9)),
                                    overflow: TextOverflow.clip,
                                  ),
                                  height: 50.h,
                                  width: 200.w,
                                ),
                                SizedBox(
                                  width: 195.w,
                                  child: Text(
                                    "California USA Viking City asd",
                                    style: GoogleFonts.nunito(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12.sp,
                                      color: Colors.white.withOpacity(0.5),
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: double.maxFinite,
                      height: 180.h,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                          color: Colors.brown.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(25)),
                      child: Column(
                        children: [
                          CarouselSlider.builder(
                            itemCount: urlImages.length,
                            itemBuilder:
                                (BuildContext context, int index, int realIndex) {
                              final urlimage = urlImages[index];
                              return buildImage(urlimage, index);
                            },
                            options: CarouselOptions(
                              enlargeCenterPage: false,
                              autoPlay: true,
                              enableInfiniteScroll: true,
                              autoPlayCurve: Curves.linear,
                              viewportFraction: 0.8,
                              height: 180.h,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 40.h,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 0.h),
                            child: Row(
                              children: [
                                Icon(
                                  CupertinoIcons.person_3_fill,
                                  size: 25.sp,
                                ),
                                SizedBox(
                                  width: 8.w,
                                ),
                                Text(
                                  "3579",
                                  style: TextStyle(fontSize: 14.sp),
                                ),
                                SizedBox(
                                  width: 5.w,
                                ),
                                Text(
                                  "Volunteers",
                                  style: GoogleFonts.nunito(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14.sp),
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10.w, vertical: 0.h),
                            child: Container(
                              height: 30.h,
                              decoration: BoxDecoration(
                                  color: Colors.green.withOpacity(0.9),
                                  borderRadius: BorderRadius.circular(25)),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 0.h, horizontal: 20.w),
                                child: Center(
                                    child: Text(
                                  "Join",
                                  style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.sp),
                                )),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Positioned(
                top: 40.h,
                left: 245.w,
                child: Container(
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
              ),
            ])
          ],
        ),
      ),
    );
  }

  Center mainCardsLoading() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Column(
          children: [
            Stack(children: [
              Container(
                height: 300.h,
                width: 338.w,
                decoration: BoxDecoration(
                    color: Color(0xFF2A2B30),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                          offset: const Offset(0, 4),
                          blurRadius: 20,
                          color: Colors.black.withOpacity(0.4))
                    ]),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
                      child: Row(
                        children: [
                          ShimmerContainer(
                            baseColor: Colors.grey.withOpacity(0.2),
                            highlightColor: Colors.white.withOpacity(0.4),
                            radius: 50.r,
                            width: 55.w,
                            height: 55.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 2.h, horizontal: 8.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ShimmerContainer(
                                  height: 40.h,
                                  width: 250.w,
                                  baseColor: Colors.grey.withOpacity(0.2),
                                  highlightColor: Colors.white.withOpacity(0.4),
                                  radius: 10.r,
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(vertical: 5.h),
                                  child: ShimmerContainer(
                                    baseColor: Colors.grey.withOpacity(0.2),
                                    highlightColor: Colors.white.withOpacity(0.4),
                                    width: 195.w,
                                    height: 15.h,
                                    radius: 6.r,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    ShimmerContainer(
                      width: double.maxFinite,
                      height: 180.h,
                      baseColor: Colors.grey.withOpacity(0.2),
                      highlightColor: Colors.white.withOpacity(0.4),
                      radius: 20.r,
                    ),
                    Container(
                      height: 40.h,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 0.h),
                            child: Row(
                              children: [
                                Icon(
                                  CupertinoIcons.person_3_fill,
                                  size: 25.sp,
                                ),
                                SizedBox(
                                  width: 8.w,
                                ),
                                ShimmerContainer(
                                  width: 100.w,
                                  height: 28.h,
                                  baseColor: Colors.grey.withOpacity(0.2),
                                  highlightColor: Colors.white.withOpacity(0.4),
                                  radius: 8.r,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Positioned(
                left: 290.w,
                top: 50.h,
                child: Container(
                    height: 22.h, child: Lottie.asset("assets/合成 2.json")),
              ),
            ])
          ],
        ),
      ),
    );
  }

  Container get buildTopScrolls {
    return Container(
      color: Colors.transparent,
      child: Padding(
        padding: EdgeInsets.only(left: 20.w),
        child: Row(
          children: <Widget>[
            InkWell(
              onTap: () {
                scrollController.dispose();
                scrollController =
                    FixedExtentScrollController(initialItem: index);
                showCupertinoModalPopup(
                    context: context,
                    builder: (context) => CupertinoActionSheet(
                          actions: [
                            buildPicker(),
                          ],
                        ));
              },
              child: Container(
                height: 30.h,
                decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                          offset: const Offset(0, 4),
                          blurRadius: 20,
                          color: Colors.black.withOpacity(0.4))
                    ]),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 3.h, horizontal: 10.w),
                  child: Center(
                    child: Shimmer.fromColors(
                      baseColor: Color(0xFFFFFBDC),
                      highlightColor: Colors.blueAccent,
                      child: Text("Explore Sectors",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                          )),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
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

  SizedBox buildPicker() {
    return SizedBox(
      height: 260.h,
      child: CupertinoPicker(
        scrollController: scrollController,
        looping: true,
        itemExtent: 70.h,
        selectionOverlay: CupertinoPickerDefaultSelectionOverlay(
          background: CupertinoColors.activeGreen.withOpacity(0.1),
        ),
        onSelectedItemChanged: (index) {
          setState(() {
            this.index = index;
          });
        },
        children: List.generate(hscat.length, (index) {
          final isSelected = this.index == index;
          final color =
              isSelected ? CupertinoColors.white : CupertinoColors.inactiveGray;
          return Row(
            children: [
              Container(
                  height: 28.h,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 15.w,
                      ),
                      Image.asset(hscat[index].categoryIcon),
                    ],
                  )),
              Container(
                width: 300.w,
                child: Text(
                  hscat[index].categories,
                  style: GoogleFonts.poppins(
                    fontSize: 17.5.sp,
                    color: color,
                  ),
                  maxLines: 2,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class GridB extends StatefulWidget {
  const GridB({Key? key}) : super(key: key);

  @override
  State<GridB> createState() => _GridBState();
}

class _GridBState extends State<GridB> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 0.0,
        mainAxisSpacing: 15.0,
        mainAxisExtent: 300,
      ),
      itemCount: 5,
      itemBuilder: (_, index) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                20.0,
              ),
              color: Color(0xFF2A2B30),
            ),
            child: Column(
              children: [
                Column(
                  children: [
                    Container(
                      height: 60,
                      decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20))),
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CircleAvatar(radius: 22,),
                          Container(
                            height: 30,
                            decoration: BoxDecoration(color: Colors.blueAccent,borderRadius: BorderRadius.circular(10)),
                            child: Padding(
                              padding:  EdgeInsets.symmetric(horizontal: 10),
                              child: Center(child: Text("Follow",style: GoogleFonts.poppins(fontWeight: FontWeight.w600,fontSize: 12.5),)),
                            ),
                          )
                        ],
                      ),
                    ),
                    ),
                    Container(
                      height: 137,
                    )
                  ],
                ),
                Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(color:Color(0xFFFFFBDC).withOpacity(0.1),borderRadius: BorderRadius.only(bottomRight: Radius.circular(20),bottomLeft: Radius.circular(20)),),
                      child: Padding(
                        padding:  EdgeInsets.symmetric(vertical: 5,horizontal: 8),
                        child: Text("Climate Action UFM Europe",style: GoogleFonts.poppins(fontWeight: FontWeight.bold,fontSize: 18,color: Colors.white.withOpacity(0.9)),overflow: TextOverflow.ellipsis,maxLines: 3,),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

class MenuItem {
  final String text;
  final IconData icon;

  const MenuItem({
    required this.text,
    required this.icon,
  });
}

class MenuItems {
  static const List<MenuItem> firstItems = [moreVolunteers];
  static const List<MenuItem> secondItems = [lessVolunteers];

  static const moreVolunteers =
      MenuItem(text: 'More Volunteers', icon: CupertinoIcons.person_3);
  static const lessVolunteers =
      MenuItem(text: 'Less Volunteers', icon: Icons.person);
  static Widget buildItem(MenuItem item) {
    return Row(
      children: [
        Icon(item.icon, color: Colors.white, size: 22),
        const SizedBox(
          width: 10,
        ),
        Text(
          item.text,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  static onChanged(BuildContext context, MenuItem item) {
    switch (item) {
      case MenuItems.moreVolunteers:
        break;
      case MenuItems.lessVolunteers:
        //Do something
        break;
    }
  }
}

Widget buildImage(String urlimage, int index) => Image.asset(
      urlimage,
      fit: BoxFit.cover,
    );

//
// class CardScrollWidget extends StatelessWidget {
//   var currentPage;
//
//   CardScrollWidget(this.currentPage, {super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var padding = 15.h;
//     var verticalInset = 20.h;
//
//     return AspectRatio(
//       aspectRatio: widgetAspectRatio,
//       child: LayoutBuilder(builder: (context, contraints) {
//         var width = contraints.maxWidth;
//         var height = contraints.maxHeight;
//
//         var safeWidth = width - 2 * padding;
//         var safeHeight = height - 2 * padding;
//
//         var heightOfPrimaryCard = safeHeight;
//         var widthOfPrimaryCard = heightOfPrimaryCard * cardAspectRatio;
//
//         var primaryCardLeft = safeWidth - widthOfPrimaryCard;
//         var horizontalInset = primaryCardLeft / 2;
//
//         List<Widget> cardList = [];
//
//         for (var i = 0; i < images.length; i++) {
//           var delta = i - currentPage;
//           bool isOnRight = delta > 0;
//
//           var start = padding +
//               max(
//                   primaryCardLeft -
//                       horizontalInset * -delta * (isOnRight ? 15 : 1),
//                   0.0);
//           var cardItem = Positioned.directional(
//             top: padding + verticalInset * max(-delta, 0.0),
//             bottom: padding + verticalInset * max(-delta, 0.0),
//             start: start,
//             textDirection: TextDirection.rtl,
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(28.0),
//               child: Container(
//                 decoration: const BoxDecoration(
//                     color: Colors.white,
//                     boxShadow: [
//                       BoxShadow(
//                           color: Colors.black12,
//                           offset: Offset(3.0, 6.0),
//                           blurRadius: 15.0)
//                     ]),
//                 child: AspectRatio(
//                   aspectRatio: cardAspectRatio,
//                   child: Stack(
//                     fit: StackFit.expand,
//                     children: <Widget>[
//                       Image.asset(images[i], fit: BoxFit.cover),
//                       Align(
//                         alignment: Alignment.bottomLeft,
//                         child: SingleChildScrollView(
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: <Widget>[
//                               Padding(
//                                 padding: EdgeInsets.symmetric(
//                                     horizontal: 20.0.w, vertical: 0.h),
//                                 child: Text(title[i],
//                                     style: GoogleFonts.poppins(
//                                         fontWeight: FontWeight.w600,
//                                         fontSize: 20)),
//                               ),
//                               SizedBox(
//                                 height: 10.0.h,
//                               ),
//                               Padding(
//                                 padding: EdgeInsets.only(
//                                     left: 12.0.w, bottom: 12.0.h),
//                                 child: Container(
//                                   padding: EdgeInsets.symmetric(
//                                       horizontal: 22.0.h, vertical: 6.0.h),
//                                   decoration: BoxDecoration(
//                                       color: Colors.blueAccent,
//                                       borderRadius:
//                                           BorderRadius.circular(20.0)),
//                                   child: const Text("Read Later",
//                                       style: TextStyle(color: Colors.white)),
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           );
//           cardList.add(cardItem);
//         }
//         return Stack(
//           children: cardList,
//         );
//       }),
//     );
//   }
// }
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

// ListView.builder(
// shrinkWrap: true,
// physics: const NeverScrollableScrollPhysics(),
// primary: false,
// itemExtent: 280,
// itemCount: hswid.length,
// itemBuilder: (context, index) {
// return Padding(
// padding:  EdgeInsets.symmetric(
// horizontal: 14.5.w, vertical: 9.h),
// child: Stack(
// children: [
// Positioned(
// top:10.h,
// bottom: 2.h,
// left: 1.4.w,
// right: 1.4.w,
// child: Container(
// decoration: BoxDecoration(
// color: const Color(0xFF2A2B30),
// borderRadius:
// BorderRadius.circular(25),
// boxShadow: const [
// BoxShadow(
// offset: Offset(10, 50),
// blurRadius: 22,
// color: Colors.black,
// )
// ]
// ),
// ),
// ),
// Positioned(
// left: 6.w,
// right: 6.w,
// child: Container(
// height: 180.h,
// decoration: BoxDecoration(boxShadow: [
// BoxShadow(
// offset: const Offset(0, 4),
// blurRadius: 20,
// color:
// Colors.black.withOpacity(0.5))
// ]),
// child: ClipRRect(
// borderRadius: BorderRadius.circular(25),
// child: Image.asset(hswid[index].bgImage,
// fit: BoxFit.cover),
// ),
// ),
// ),
// Positioned(
// top: 140.h,
// left: 240.w,
// child: Column(
// children: <Widget>[
// GestureDetector(
// onTap: (){
// setState(() {
// isFollowedByMe = !hswid[index].isfollowed;
// });
// },
// child: AnimatedContainer(
// height: 32.h,
// width: 75.w,
// decoration: BoxDecoration(
// borderRadius:
// BorderRadius.circular(25),
// color: isFollowedByMe? Colors.blueAccent : Colors.green,
// boxShadow: [
// BoxShadow(
// offset:
// const Offset(0, 4),
// blurRadius: 20,
// color: Colors.black
//     .withOpacity(0.5))
// ]
// //             boxShadow:[
// //             BoxShadow(
// //             offset: Offset(0,4),
// //     blurRadius: 20,
// //     color: Colors.black.withOpacity(0.5)
// // )
// ),
// duration: Duration(milliseconds: 300),
// child: Center(
// child: Text(
// "Follow",
// style: GoogleFonts.poppins(
// color:
// const Color(0xFFFEFFED),
// fontWeight:
// FontWeight.w600,fontSize: 13.sp),
// textAlign: TextAlign.center,
// ),
// ),
// ),
// )
// ],
// ),
// ),
// Positioned(
// top: 148.h,
// left: 20.w,
// child: Column(
// children: <Widget>[
// Container(
// height: 20.h,
// width: 100.w,
// decoration: BoxDecoration(
// borderRadius:
// BorderRadius.circular(6),
// color: const Color(0xFFFEFFED),
// boxShadow: [
// BoxShadow(
// offset: const Offset(0, 4),
// blurRadius: 20,
// color: Colors.black
//     .withOpacity(0.5))
// ]
// //             boxShadow:[
// //             BoxShadow(
// //             offset: Offset(0,4),
// //     blurRadius: 20,
// //     color: Colors.black.withOpacity(0.5)
// // )
// ),
// child: Center(
// child: Text(
// hswid[index].kraftType,
// style: GoogleFonts.poppins(
// color: Colors.black,
// fontWeight: FontWeight.w500,
// fontSize: 12.sp),
// textAlign: TextAlign.center,
// ),
// ),
// )
// ],
// ),
// ),
// Positioned(
// left: 240.w,
// top: 220.h,
// child: Container(
// width: 90.w,
// height: 40.h,
// decoration: BoxDecoration(
// borderRadius: const BorderRadius.only(
// topLeft: Radius.circular(25),
// bottomRight: Radius.circular(24)),
// color: Colors.black,
// boxShadow: [
// BoxShadow(
// offset: const Offset(0, 4),
// blurRadius: 20,
// color: Colors.black
//     .withOpacity(0.4))
// ]),
// padding:  EdgeInsets.symmetric(
// vertical: 10.h),
// alignment: Alignment.center,
// child: Center(
// child: Text(
// "Join Us",
// style: GoogleFonts.poppins(
// fontWeight: FontWeight.w600,
// color: const Color(0xFFFEFFED)),
// )),
// ),
// ),
// Positioned(
// top: 6.h,
// left: 20.w,
// child: CircleAvatar(
// backgroundColor: Colors.transparent,
// radius: 25.r,
// backgroundImage: AssetImage(hswid[index].logoOfKraft),
// ),
// ),
// Positioned(
// top: 210.h,
// left: 16.w,
// child: Row(
// mainAxisAlignment:
// MainAxisAlignment.spaceAround,
// children: <Widget>[
// Icon(
// CupertinoIcons.map_fill,
// color: Colors.black,
// size: 20.sp,
// ),
// SizedBox(
// width: 10.w,
// ),
// Text(
// hswid[index].location,
// style: GoogleFonts.poppins(
// fontWeight: FontWeight.w600,
// fontSize: 10.sp,
// color: Colors.black
//     .withOpacity(0.8)),
// )
// ],
// ),
// ),
// Positioned(
// top: 230.h,
// left: 13.w,
// child: Row(
// mainAxisAlignment:
// MainAxisAlignment.spaceEvenly,
// children: [
// const Icon(
// Icons.category_rounded,
// color: Colors.black,
// ),
// SizedBox(
// width: 8.w,
// ),
// Text(
// "Agriculture",
// style: GoogleFonts.poppins(
// fontWeight: FontWeight.w600,
// fontSize: 10.sp,
// color: Colors.black
//     .withOpacity(0.8)),
// ),
// SizedBox(
// width: 10.w,
// ),
// Text(
// "7+ Categories",
// style: GoogleFonts.poppins(
// fontWeight: FontWeight.w600,
// fontSize: 10.sp,
// color: Colors.blueAccent),
// )
// ],
// ),
// ),
// Positioned(
// top: 184.h,
// left: 16.w,
// child: Container(
// height: 25.h,
// width: 100.w,
// decoration: BoxDecoration(
// color: Colors.pinkAccent,
// borderRadius:
// BorderRadius.circular(25),
// boxShadow: [
// BoxShadow(
// offset: const Offset(0, 4),
// blurRadius: 20,
// color: Colors.black
//     .withOpacity(0.5))
// ]),
//
// //       boxShadow: [
// //       BoxShadow(
// //       offset: Offset(10,50),
// //   blurRadius: 22,
// //   color: Colors.black,
// // )
// child: Row(
// children: [
// SizedBox(
// width: 10.w,
// ),
// Icon(
// Icons.person,
// color: Colors.white,
// size: 18.sp,
// ),
// const SizedBox(
// width: 10,
// ),
// Text(
// "${hswid[index].followers}",
// style: GoogleFonts.poppins(
// fontWeight: FontWeight.w600),
// )
// ],
// ),
// ),
// ),
// Positioned(
// top: 185.h,
// left: 140.w,
// child: Row(
// children: [
// Text(
// "Volunteers",
// style: GoogleFonts.poppins(
// fontWeight: FontWeight.w600,
// color: Colors.black),
// ),
// SizedBox(
// width: 8.w,
// ),
// Text(
// "${hswid[index].volunteersCount}",
// style: GoogleFonts.poppins(
// fontWeight: FontWeight.w800,
// color: Colors.black),
// )
// ],
// ),
// ),
// Positioned(
// top: 3.h,
// left: 73.w,
// child: Column(
// mainAxisAlignment:
// MainAxisAlignment.start,
// children: [
// Padding(
// padding:  EdgeInsets.symmetric(
// vertical: 0.h, horizontal: 0.w),
// child: SizedBox(
// width: 240,
// child: Text(
// hswid[index].nameOfKraft,
// style: GoogleFonts.poppins(
// fontWeight: FontWeight.bold,
// fontSize: 16.sp,
// color: Colors.white,
// shadows: [
// const Shadow(
// color: Colors.black,
// offset: Offset(2.0, 2.0),
// blurRadius: 85,
// )
// ]),
// maxLines: 2,
// ),
// ),
// ),
// ],
// ),
// ),
// ],
// ),
// );
// }),

class MyPopupMenu extends StatefulWidget {
  final Widget child;
  MyPopupMenu({Key? key, required this.child})
      : assert(child.key != null),
        super(key: key);

  @override
  _MyPopupMenuState createState() => _MyPopupMenuState();
}

class _MyPopupMenuState extends State<MyPopupMenu> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: widget.child,
      onTap: _showPopupMenu,
    );
  }

  void _showPopupMenu() {
    //Find renderbox object
    RenderBox renderBox = (widget.child.key as GlobalKey)
        .currentContext
        ?.findRenderObject() as RenderBox;
    Offset position = renderBox.localToGlobal(Offset.zero);

    showCupertinoDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return PopupMenuContent(
            position: position,
            size: renderBox.size,
            onAction: (x) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                duration: const Duration(seconds: 1),
                content: Text('Action => $x'),
              ));
            },
          );
        });
  }
}

class PopupMenuContent extends StatefulWidget {
  final Offset position;
  final Size size;
  final ValueChanged<String>? onAction;
  const PopupMenuContent(
      {Key? key, required this.position, required this.size, this.onAction})
      : super(key: key);

  @override
  _PopupMenuContentState createState() => _PopupMenuContentState();
}

class _PopupMenuContentState extends State<PopupMenuContent>
    with SingleTickerProviderStateMixin {
  //Let's create animation
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _animationController, curve: Curves.easeOut));
    super.initState();

    WidgetsBinding.instance?.addPostFrameCallback((timeStamp) {
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _closePopup("");
        return false;
      },
      child: GestureDetector(
        onTap: () => _closePopup(""),
        child: Material(
          type: MaterialType.transparency,
          child: Container(
            height: double.maxFinite,
            width: double.maxFinite,
            color: Colors.transparent,
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  right:
                      (MediaQuery.of(context).size.width - widget.position.dx) -
                          widget.size.width,
                  top: widget.position.dy,
                  child: AnimatedBuilder(
                    animation: _animationController,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _animation.value,
                        alignment: Alignment.topRight,
                        child: Opacity(opacity: _animation.value, child: child),
                      );
                    },
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: double.maxFinite,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 24),
                        margin: const EdgeInsets.only(left: 64),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(.1),
                                blurRadius: 8,
                              )
                            ]),
                        child: Column(
                          children: [
                            //Repeat now
                            GestureDetector(
                              onTap: () => _closePopup("repeatNow"),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFF0E3),
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child: const Icon(
                                      Icons.repeat,
                                      color: Colors.red,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 12,
                                  ),
                                  Text(
                                    "Repeat Now",
                                    style: TextStyle(
                                        color: Colors.black.withOpacity(.7),
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                            //Edit workout
                            const SizedBox(
                              height: 16,
                            ),

                            GestureDetector(
                              onTap: () => _closePopup("editWorkout"),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE1E1FC),
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child: const Icon(
                                      Icons.edit,
                                      color: Color(0xFF3840A2),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 12,
                                  ),
                                  Text(
                                    "Edit Workout",
                                    style: TextStyle(
                                        color: Colors.black.withOpacity(.7),
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                            //Share workout
                            const SizedBox(
                              height: 16,
                            ),

                            GestureDetector(
                              onTap: () => _closePopup("ShareNow"),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFDDF3FD),
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child: const Icon(
                                      Icons.share,
                                      color: Color(0xFF0586C0),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 12,
                                  ),
                                  Text(
                                    "Share Now",
                                    style: TextStyle(
                                        color: Colors.black.withOpacity(.7),
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),

                            //Chat box
                            const SizedBox(
                              height: 32,
                            ),

                            GestureDetector(
                              onTap: () => _closePopup("getHelp"),
                              child: Container(
                                width: double.maxFinite,
                                height: 150,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFC2E3F6),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.messenger_outline_rounded,
                                        color: Color(0xff1e93ad),
                                        size: 44,
                                      ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      const Text(
                                        "Get Help",
                                        style: TextStyle(
                                            color: Color(0xff1e93ad),
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _closePopup(String action) {
    _animationController.reverse().whenComplete(() {
      Navigator.of(context).pop();

      if (action.isNotEmpty) widget.onAction?.call(action);
    });
  }
}
