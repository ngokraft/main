// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:ngokraft/pages/login/theme_colors.dart';
// import '../../extraComponents/data.dart';
// import '../Home/HomeScreen.dart';
// import 'font_size.dart';
// import 'loginpage/login_page.dart';
// import 'main_button.dart';
//
//
// class StartPage extends StatefulWidget {
//    StartPage({Key? key}) : super(key: key);
//
//   @override
//   _StartPageState createState() => _StartPageState();
// }
// var cardAspectRatio = 12.0 / 16.0;
// var widgetAspectRatio = cardAspectRatio * 1.2;
//
//
// class _StartPageState extends State<StartPage> with SingleTickerProviderStateMixin{
//   late AnimationController _con;
//   late TextEditingController _textEditingController;
//   int index = 0;
//   late FixedExtentScrollController scrollController;
//
//   int toggle = 0;
//
//   bool isFollowedByMe = false;
//
//   @override
//   void initState() {
//   scrollController = FixedExtentScrollController(initialItem: index);
//   super.initState();
//   _textEditingController = TextEditingController();
//   _con = AnimationController(
//   vsync: this,
//   duration: const Duration(milliseconds: 375),
//   );
//   }
//
//   @override
//   void dispose() {
//   scrollController.dispose();
//   super.dispose();
//   }
//
//   var currentPage = images.length - 1.0;
//
//   @override
//   Widget build(BuildContext context) {
//   PageController controller = PageController(initialPage: images.length - 1);
//   controller.addListener(() {
//   setState(() {
//   currentPage = controller.page!;
//   });
//   });
//
//   return Scaffold(
//       body: Stack(
//         children: [
//           Stack(
//             children: <Widget>[
//               CardScrollWidget(currentPage),
//               Positioned.fill(
//                 child: PageView.builder(
//                   itemCount: images.length,
//                   controller: controller,
//                   reverse: true,
//                   itemBuilder: (context, index) {
//                     return Container();
//                   },
//                 ),
//               )
//             ],
//           ),
//           Container(
//             height: MediaQuery.of(context).size.height,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [
//                   Colors.transparent,
//                   Colors.transparent,
//                   ThemeColors.scaffoldBgColor,
//                 ],
//               ),
//             ),
//           ),
//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(32.0),
//               child: Column(
//                 children: [
//                   const Spacer(),
//                   Text(
//                     'Find the best spots for your next\npicture or photoshoot.',
//                     textAlign: TextAlign.center,
//                     style: GoogleFonts.poppins(
//                       color: ThemeColors.whiteTextColor,
//                       fontSize: FontSize.medium,
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 25),
//                     child: MainButton(
//                       onTap: () => Navigator.pushReplacement(
//                         context,
//                         CupertinoPageRoute(
//                           builder: (context) => const LoginPage(),
//                         ),
//                         result: false,
//                       ),
//                       text: 'Get Started',
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }







import 'package:animated_flip_counter/animated_flip_counter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import '../../extraComponents/data.dart';
import 'dart:math';
import 'package:ngokraft/data_classes/GRdatabase.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  int index = 0;

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

var cardAspectRatio = 12.0 / 16.0;
var widgetAspectRatio = cardAspectRatio * 1.2;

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
    super.dispose();
  }

  var currentPage = images.length - 1.0;

  @override
  Widget build(BuildContext context) {
    PageController controller = PageController(initialPage: images.length - 1);
    controller.addListener(() {
      setState(() {
        currentPage = controller.page!;
      });
    });

    return Material(
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              Positioned(
                right: -140,
                height: 400,
                child: Transform.rotate(
                    angle: 90 * 3.141592653589793 / 180,
                    child: Lottie.asset('assets/57018-fondo-con-plantas.json')),
              ),
              Scaffold(
                backgroundColor: Colors.transparent,
                body: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  child: Column(
                    children: [

                      buildTopSearch,
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20.0, vertical: 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              "NGOKRaft",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold, fontSize: 35),
                            ),
                          ],
                        ),
                      ),
                      buildTopScrolls,
                      Padding(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.pink.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20.0),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 18.0, vertical: 6.0),
                                      child: Center(
                                        child: InkWell(
                                          onTap: () {
                                            scrollController.dispose();
                                            scrollController =
                                                FixedExtentScrollController(
                                                    initialItem: index);
                                            showCupertinoModalPopup(
                                                context: context,
                                                builder: (context) =>
                                                    CupertinoActionSheet(
                                                      actions: [
                                                        buildPicker(),
                                                      ],
                                                      cancelButton:
                                                      CupertinoActionSheetAction(
                                                        child: const Text('Cancel'),
                                                        onPressed: () =>
                                                            Navigator.pop(context),
                                                      ),
                                                    ));
                                          },
                                          child: SizedBox(
                                            height: 20,
                                            child: Center(
                                              child: Text(
                                                hscat[index].categories,
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.normal,
                                                    color: Colors.white),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Stack(
                        children: <Widget>[
                          CardScrollWidget(currentPage),
                          Positioned.fill(
                            child: PageView.builder(
                              itemCount: images.length,
                              controller: controller,
                              reverse: true,
                              itemBuilder: (context, index) {
                                return Container();
                              },
                            ),
                          )
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 0, vertical: 10),
                                  child: Shimmer.fromColors(
                                      baseColor: const Color(0xFFFEE2F0),
                                      highlightColor: const Color(0xFFFEA9D2),
                                      child: Text(
                                        hscat[index].categories,
                                        style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.bold, fontSize: 25),
                                      )),
                                )),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 8),
                        child: Container(
                            width: MediaQuery.of(context).size.width,
                            height: 80,
                            decoration: BoxDecoration(color: Colors.white.withOpacity(0.9),borderRadius: BorderRadius.circular(22)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Column(
                                  children: [
                                    Text("${hswid.length}",style: GoogleFonts.poppins(fontWeight: FontWeight.bold,color: Colors.black,fontSize: 30),),
                                    Text("Krafts",style: GoogleFonts.poppins(fontWeight: FontWeight.bold,color: Colors.black),)
                                  ],
                                ),
                                Column(
                                  children: [
                                    AnimatedFlipCounter(
                                      value: hswid[index].volunteersCount,
                                      duration: const Duration(milliseconds: 500),
                                      textStyle: GoogleFonts.poppins(fontWeight: FontWeight.bold,color: Colors.black,fontSize: 30),
                                    ),
                                    Text("Volunteers",style: GoogleFonts.poppins(fontWeight: FontWeight.bold,color: Colors.black),)
                                  ],
                                ),
                                Column(
                                  children: [
                                    Text("165",style: GoogleFonts.poppins(fontWeight: FontWeight.bold,color: Colors.black,fontSize: 30),),
                                    Text("Cities",style: GoogleFonts.poppins(fontWeight: FontWeight.bold,color: Colors.black),)
                                  ],
                                )
                              ],
                            )
                        ),
                      ),
                      Column(
                        children: [
                          ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              primary: false,
                              itemExtent: 280,
                              itemCount: hswid.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding:  EdgeInsets.symmetric(
                                      horizontal: MediaQuery.of(context).size.width *0.04, vertical: MediaQuery.of(context).size.height*0.0127),
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        top:MediaQuery.of(context).size.height*0.02,
                                        bottom: MediaQuery.of(context).size.height/300,
                                        left: MediaQuery.of(context).size.width / 250,
                                        right: MediaQuery.of(context).size.width /300,
                                        child: Container(
                                          height: MediaQuery.of(context).size.height*0.4,
                                          width: MediaQuery.of(context).size.width*0.92,
                                          decoration: BoxDecoration(
                                              color: const Color(0xFFF6F2E7),
                                              borderRadius:
                                              BorderRadius.circular(25),
                                              boxShadow: const [
                                                BoxShadow(
                                                  offset: Offset(10, 50),
                                                  blurRadius: 22,
                                                  color: Colors.black,
                                                )
                                              ]
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        left: MediaQuery.of(context).size.width*0.016,

                                        child: Container(
                                          width: MediaQuery.of(context).size.width*0.888,
                                          height: MediaQuery.of(context).size.height*0.23,
                                          decoration: BoxDecoration(boxShadow: [
                                            BoxShadow(
                                                offset: const Offset(0, 4),
                                                blurRadius: 20,
                                                color:
                                                Colors.black.withOpacity(0.5))
                                          ]),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(25),
                                            child: Image.asset(hswid[index].bgImage,
                                                width: MediaQuery.of(context).size.width*0.888,
                                                height: MediaQuery.of(context).size.height*0.23,
                                                fit: BoxFit.cover),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: MediaQuery.of(context).size.height*0.18,
                                        left: MediaQuery.of(context).size.width*0.66,
                                        child: Column(
                                          children: <Widget>[
                                            GestureDetector(
                                              onTap: (){
                                                setState(() {
                                                  isFollowedByMe = !hswid[index].isfollowed;
                                                });
                                              },
                                              child: AnimatedContainer(
                                                height: MediaQuery.of(context).size.height*0.04,
                                                width: MediaQuery.of(context).size.width*0.2,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                    BorderRadius.circular(25),
                                                    color: isFollowedByMe? Colors.blueAccent : Colors.green,
                                                    boxShadow: [
                                                      BoxShadow(
                                                          offset:
                                                          const Offset(0, 4),
                                                          blurRadius: 20,
                                                          color: Colors.black
                                                              .withOpacity(0.5))
                                                    ]
                                                  //             boxShadow:[
                                                  //             BoxShadow(
                                                  //             offset: Offset(0,4),
                                                  //     blurRadius: 20,
                                                  //     color: Colors.black.withOpacity(0.5)
                                                  // )
                                                ),
                                                duration: Duration(milliseconds: 300),
                                                child: Center(
                                                  child: Text(
                                                    "Follow",
                                                    style: GoogleFonts.poppins(
                                                        color:
                                                        const Color(0xFFFEFFED),
                                                        fontWeight:
                                                        FontWeight.w600,fontSize: MediaQuery.of(context).size.height*0.017),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        top: 148,
                                        left: 20,
                                        child: Column(
                                          children: <Widget>[
                                            Container(
                                              height: 20,
                                              width: 100,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                  BorderRadius.circular(6),
                                                  color: const Color(0xFFFEFFED),
                                                  boxShadow: [
                                                    BoxShadow(
                                                        offset: const Offset(0, 4),
                                                        blurRadius: 20,
                                                        color: Colors.black
                                                            .withOpacity(0.5))
                                                  ]
                                                //             boxShadow:[
                                                //             BoxShadow(
                                                //             offset: Offset(0,4),
                                                //     blurRadius: 20,
                                                //     color: Colors.black.withOpacity(0.5)
                                                // )
                                              ),
                                              child: Center(
                                                child: Text(
                                                  hswid[index].kraftType,
                                                  style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        left: 240,
                                        top: 220,
                                        child: Container(
                                          width: 90,
                                          height: 40,
                                          decoration: BoxDecoration(
                                              borderRadius: const BorderRadius.only(
                                                  topLeft: Radius.circular(25),
                                                  bottomRight: Radius.circular(24)),
                                              color: Colors.black,
                                              boxShadow: [
                                                BoxShadow(
                                                    offset: const Offset(0, 4),
                                                    blurRadius: 20,
                                                    color: Colors.black
                                                        .withOpacity(0.4))
                                              ]),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10),
                                          alignment: Alignment.center,
                                          child: Center(
                                              child: Text(
                                                "Join Us",
                                                style: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w600,
                                                    color: const Color(0xFFFEFFED)),
                                              )),
                                        ),
                                      ),
                                      Positioned(
                                        top: 6,
                                        left: 20,
                                        child: CircleAvatar(
                                          backgroundColor: Colors.transparent,
                                          radius: 25,
                                          backgroundImage: AssetImage(hswid[index].logoOfKraft),
                                        ),
                                      ),
                                      Positioned(
                                        top: 210,
                                        left: 16,
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                          children: <Widget>[
                                            const Icon(
                                              CupertinoIcons.map_fill,
                                              color: Colors.black,
                                              size: 20,
                                            ),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            Text(
                                              hswid[index].location,
                                              style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 10,
                                                  color: Colors.black
                                                      .withOpacity(0.8)),
                                            )
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        top: 230,
                                        left: 13,
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                          children: [
                                            const Icon(
                                              Icons.category_rounded,
                                              color: Colors.black,
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Text(
                                              "Agriculture",
                                              style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 10,
                                                  color: Colors.black
                                                      .withOpacity(0.8)),
                                            ),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            Text(
                                              "7+ Categories",
                                              style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 10,
                                                  color: Colors.blueAccent),
                                            )
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        top: 184,
                                        left: 16,
                                        child: Container(
                                          height: 25,
                                          width: 100,
                                          decoration: BoxDecoration(
                                              color: Colors.pinkAccent,
                                              borderRadius:
                                              BorderRadius.circular(25),
                                              boxShadow: [
                                                BoxShadow(
                                                    offset: const Offset(0, 4),
                                                    blurRadius: 20,
                                                    color: Colors.black
                                                        .withOpacity(0.5))
                                              ]),

                                          //       boxShadow: [
                                          //       BoxShadow(
                                          //       offset: Offset(10,50),
                                          //   blurRadius: 22,
                                          //   color: Colors.black,
                                          // )
                                          child: Row(
                                            children: [
                                              const SizedBox(
                                                width: 10,
                                              ),
                                              const Icon(
                                                Icons.person,
                                                color: Colors.white,
                                                size: 18,
                                              ),
                                              const SizedBox(
                                                width: 10,
                                              ),
                                              Text(
                                                "${hswid[index].followers}",
                                                style: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w600),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: 185,
                                        left: 140,
                                        child: Row(
                                          children: [
                                            Text(
                                              "Volunteers",
                                              style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black),
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Text(
                                              "${hswid[index].volunteersCount}",
                                              style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w800,
                                                  color: Colors.black),
                                            )
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        top: 3,
                                        left: 73,
                                        child: Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.symmetric(
                                                  vertical: 0, horizontal: 0),
                                              child: SizedBox(
                                                width: 240,
                                                child: Text(
                                                  hswid[index].nameOfKraft,
                                                  style: GoogleFonts.poppins(
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 16,
                                                      color: Colors.white,
                                                      shadows: [
                                                        const Shadow(
                                                          color: Colors.black,
                                                          offset: Offset(2.0, 2.0),
                                                          blurRadius: 85,
                                                        )
                                                      ]),
                                                  maxLines: 2,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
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

  Container get buildTopScrolls{
    return Container(
      color: Colors.transparent,
      child: Padding(
        padding:  EdgeInsets.only(left: MediaQuery.of(context).size.width / 17),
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
                      cancelButton: CupertinoActionSheetAction(
                        child: const Text('Cancel'),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ));
              },
              child: const Text("40+ Categories",
                  style: TextStyle(color: Colors.blueAccent)),
            ),
            const SizedBox(
              width: 5,
            ),
            const Icon(
              CupertinoIcons.arrow_right_circle_fill,
              color: Colors.blueAccent,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Container get buildTopSearch {
    return Container(
      color: Colors.transparent,
      child: Container(
        height: MediaQuery.of(context).size.height/10,
        width: MediaQuery.of(context).size.width/1.10,
        alignment: Alignment.centerLeft,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 375),
          height: MediaQuery.of(context).size.height/17,
          width: (toggle == 0) ? MediaQuery.of(context).size.width /7.8 : MediaQuery.of(context).size.width / 1,
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: const Color(0xFFF6F3DE).withOpacity(0.9),
            borderRadius: BorderRadius.circular(30.0),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                spreadRadius: -10.0,
                blurRadius: 10.0,
                offset: Offset(0.0, 10.0),
              ),
            ],
          ),
          child: Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 375),
                top: MediaQuery.of(context).size.height/160,
                right: MediaQuery.of(context).size.width/45,
                curve: Curves.easeOut,
                child: AnimatedOpacity(
                  opacity: (toggle == 0) ? 0.0 : 1.0,
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      color: Colors.pink.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    child: AnimatedBuilder(
                      builder: (context, widget) {
                        return Transform.rotate(
                          angle: _con.value * 2.0 * pi,
                          child: widget,
                        );
                      },
                      animation: _con,
                      child: const Icon(
                        Icons.mic,
                        size: 20.0,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 375),
                left: (toggle == 0) ? 20.0 : 40.0,
                curve: Curves.easeOut,
                top: 11.0,
                child: AnimatedOpacity(
                  opacity: (toggle == 0) ? 0.0 : 1.0,
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    height: 23.0,
                    width: 180.0,
                    child: TextField(
                      controller: _textEditingController,
                      cursorRadius: const Radius.circular(10.0),
                      cursorWidth: 2.0,
                      cursorColor: Colors.black,
                      decoration: InputDecoration(
                        floatingLabelBehavior: FloatingLabelBehavior.never,
                        labelText: ' Search sectors',
                        labelStyle: const TextStyle(
                          color: Colors.brown,
                          fontSize: 15.50,
                          fontWeight: FontWeight.w500,
                        ),
                        alignLabelWithHint: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.0),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Material(
                color: Colors.white.withOpacity(0.5),
                borderRadius: BorderRadius.circular(30.0),
                child: IconButton(
                  splashRadius: 19.0,
                  icon: Image.asset(
                    'assets/search.png',
                    height: 19.0,
                  ),
                  onPressed: () {
                    setState(
                          () {
                        if (toggle == 0) {
                          toggle = 1;
                          _con.forward();
                        } else {
                          toggle = 0;
                          _textEditingController.clear();
                          _con.reverse();
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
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
      height: MediaQuery.of(context).size.height/ 3,
      child: CupertinoPicker(
        scrollController: scrollController,
        looping: true,
        itemExtent: MediaQuery.of(context).size.height/13,
        selectionOverlay: CupertinoPickerDefaultSelectionOverlay(
          background: CupertinoColors.activeOrange.withOpacity(0.1),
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
          return Center(
            child: Text(
              hscat[index].categories,
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.height/40,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
          );
        }),
      ),
    );
  }

}



class CardScrollWidget extends StatelessWidget {
  var currentPage;

  CardScrollWidget(this.currentPage, {super.key});

  @override
  Widget build(BuildContext context) {
    var padding = MediaQuery.of(context).size.height/40;
    var verticalInset = MediaQuery.of(context).size.height/24;

    return AspectRatio(
      aspectRatio: widgetAspectRatio,
      child: LayoutBuilder(builder: (context, contraints) {
        var width = contraints.maxWidth;
        var height = contraints.maxHeight;

        var safeWidth = width - 2 * padding;
        var safeHeight = height - 2 * padding;

        var heightOfPrimaryCard = safeHeight;
        var widthOfPrimaryCard = heightOfPrimaryCard * cardAspectRatio;

        var primaryCardLeft = safeWidth - widthOfPrimaryCard;
        var horizontalInset = primaryCardLeft / 2;

        List<Widget> cardList = [];

        for (var i = 0; i < images.length; i++) {
          var delta = i - currentPage;
          bool isOnRight = delta > 0;

          var start = padding +
              max(
                  primaryCardLeft -
                      horizontalInset * -delta * (isOnRight ? 15 : 1),
                  0.0);
          var cardItem = Positioned.directional(
            top: padding + verticalInset * max(-delta, 0.0),
            bottom: padding + verticalInset * max(-delta, 0.0),
            start: start,
            textDirection: TextDirection.rtl,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28.0),
              child: Container(
                decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black12,
                          offset: Offset(3.0, 6.0),
                          blurRadius: 15.0)
                    ]),
                child: AspectRatio(
                  aspectRatio: cardAspectRatio,
                  child: Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      Image.asset(images[i], fit: BoxFit.cover),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20.0, vertical: 0),
                                child: Text(title[i],
                                    style: GoogleFonts.poppins(fontWeight: FontWeight.w600,fontSize: 20)),
                              ),
                              const SizedBox(
                                height: 10.0,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 12.0, bottom: 12.0),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 22.0, vertical: 6.0),
                                  decoration: BoxDecoration(
                                      color: Colors.blueAccent,
                                      borderRadius: BorderRadius.circular(20.0)),
                                  child: const Text("Read Later",
                                      style: TextStyle(color: Colors.white)),
                                ),
                              )
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
          cardList.add(cardItem);
        }
        return Stack(
          children: cardList,
        );
      }),
    );
  }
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
