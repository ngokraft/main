import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ngokraft/routes/mainRoutes.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import '../../data_classes/GRdatabase.dart';

class Donations extends StatefulWidget {
  Donations({Key? key}) : super(key: key);

  @override
  State<Donations> createState() => _DonationsState();
}

class _DonationsState extends State<Donations> {
  bool isLiked = false;
  int likeCount = 17;
  bool isHeartAnimating = false;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: tabs.length,
      child: Material(
        child: Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: false,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Donations",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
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
                            fontSize: 15),
                      )),
                )
              ],
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView(
              children: [
                _CategoryMain(tabs: tabs),
                SizedBox(height: 600, child: buildSlidingUpPanel(context)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  SlidingUpPanel buildSlidingUpPanel(BuildContext context) {
    return SlidingUpPanel(
      maxHeight: MediaQuery.of(context).size.height * 0.6,
      minHeight: 150,
      parallaxEnabled: true,
      parallaxOffset: 0.5,
      body: middleVertScroll(),
      panelBuilder: (controller) => PanelWidget(
        controller: controller,
        isLiked: isLiked,
      ),
      color: const Color(0xFF313131),
      borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
    );
  }

  PageView middleVertScroll() {
    return PageView.builder(
        itemCount: 10,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(10, 20, 10, 200),
            child: GestureDetector(
              child: Stack(children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.black,
                    border: Border.all(color: Colors.black),
                  ),
                  child: Center(
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 300),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(25),
                                bottomRight: Radius.circular(0),
                                topRight: Radius.circular(25),
                                bottomLeft: Radius.circular(0),
                              ),
                              image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: NetworkImage(
                                      'https://picsum.photos/id/${index + 1047}/800/1080')),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 240,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(38),
                              bottomLeft: Radius.circular(38),
                              topRight: Radius.circular(38),
                              bottomRight: Radius.circular(38),
                            ),
                            child: Container(
                              decoration: const BoxDecoration(
                                  color: Colors.transparent),
                              width: MediaQuery.of(context).size.width / 1.06,
                              height: 70,
                              child: Stack(
                                children: [
                                  BackdropFilter(
                                    filter:
                                        ImageFilter.blur(sigmaX: 10, sigmaY: 5),
                                    child: Container(
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: Colors.transparent,
                                            backgroundImage: AssetImage(
                                                hswid[index].logoOfKraft),
                                            radius: 30,
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 5,
                                                        horizontal: 0),
                                                child: SizedBox(
                                                  width: 240,
                                                  child: Text(
                                                    hswid[index].nameOfKraft,
                                                    style: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 16,
                                                        color: const Color(
                                                            0xFFF3F0DF),
                                                        shadows: [
                                                          const Shadow(
                                                            color: Colors.black,
                                                            offset: Offset(
                                                                2.0, 2.0),
                                                            blurRadius: 85,
                                                          )
                                                        ]),
                                                    maxLines: 2,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 330,
                          child: Container(
                            width: MediaQuery.of(context).size.width / 1.1,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "2700864",
                                  style: GoogleFonts.poppins(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  "3000000",
                                  style: GoogleFonts.poppins(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.blue),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                            top: 360,
                            left: 250,
                            child: CircularPercentIndicator(
                              radius: 30,
                              percent: 0.3,
                              circularStrokeCap: CircularStrokeCap.round,
                              lineWidth: 10,
                              progressColor: const Color(0xFFFEFFED),
                              backgroundColor: Colors.white.withOpacity(0.3),
                              animation: true,
                              animationDuration: 1000,
                              center: Text(
                                "37%",
                                style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFFFEFFED),
                                    fontSize: 12),
                              ),
                              // footer: Text("37%",style: GoogleFonts.poppins(fontWeight: FontWeight.bold,color: const Color(0xFFFEFFED)),),
                            )),
                        Positioned(
                            top: 320,
                            left: 2,
                            child: LinearPercentIndicator(
                              lineHeight: 10,
                              animation: true,
                              animationDuration: 1000,
                              width: MediaQuery.of(context).size.width / 1.1,
                              progressColor: Colors.pinkAccent,
                              backgroundColor: Colors.white.withOpacity(0.3),
                              percent: 0.8,
                              barRadius: const Radius.circular(38),
                            )),
                        Positioned(
                          top: 360,
                          left: 15,
                          child: Container(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Volunteers",
                                  style: GoogleFonts.poppins(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFFFEFFED)),
                                ),
                                Text(
                                  "2800",
                                  style: GoogleFonts.poppins(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 360,
                          left: 130,
                          child: Container(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Followers",
                                  style: GoogleFonts.poppins(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFFFEFFED)),
                                ),
                                Text(
                                  "297800",
                                  style: GoogleFonts.poppins(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 425,
                          left: 5,
                          child: Container(
                            width: MediaQuery.of(context).size.width / 1.1,
                            height: 130,
                            decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(15)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 7, vertical: 0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Swipe up for more",
                                        style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ]),
            ),
          );
        });
  }
}

class GradientArcProgress extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {}

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    throw UnimplementedError();
  }
}

class _CategoryMain extends StatelessWidget {
  const _CategoryMain({
    Key? key,
    required this.tabs,
  }) : super(key: key);

  final List<String> tabs;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabBar(
          isScrollable: true,
          indicatorColor: Colors.white.withOpacity(0.4),
          tabs: tabs
              .map(
                (tab) => Tab(
                  icon: Text(tab,
                      style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFF6F2E7))),
                ),
              )
              .toList(),
        )
      ],
    );
  }
}

class HeartAnimationWidget extends StatefulWidget {
  const HeartAnimationWidget(
      {Key? key,
      required this.child,
      required this.isAnimating,
      this.duration = const Duration(milliseconds: 150),
      this.onEnd})
      : super(key: key);

  @override
  State<HeartAnimationWidget> createState() => _HeartAnimationWidgetState();
  final Widget child;
  final bool isAnimating;
  final Duration duration;
  final VoidCallback? onEnd;
}

class _HeartAnimationWidgetState extends State<HeartAnimationWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> scale;

  @override
  void initState() {
    super.initState();
    final halfDuration = widget.duration.inMilliseconds ~/ 2;
    controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: halfDuration),
    );
    scale = Tween<double>(begin: 1, end: 1.2).animate(controller);
  }

  @override
  void didUpdateWidget(covariant HeartAnimationWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isAnimating != oldWidget.isAnimating) {
      doAnimation();
    }
  }

  Future doAnimation() async {
    if (widget.isAnimating) {
      await controller.forward();
      await controller.reverse();
      await Future.delayed(const Duration(milliseconds: 400));
      if (widget.onEnd != null) {
        widget.onEnd!();
      }
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      ScaleTransition(scale: scale, child: widget.child);
}

class PanelWidget extends StatelessWidget {
  final ScrollController controller;
  PanelWidget({Key? key, required this.controller, required this.isLiked})
      : super(key: key);
  int likeCount = 17;
  int index = 5;
  bool isLiked;

  @override
  Widget build(BuildContext context) => ListView(
        padding: EdgeInsets.zero,
        controller: controller,
        children: <Widget>[
          buildAboutText(),
        ],
      );

  buildAboutText() => Container(
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: double.maxFinite,
              width: 370,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                child: Stack(
                  children: [
                    const Positioned(
                        top: 0,
                        left: 150,
                        child: SizedBox(
                            height: 10,
                            width: 50,
                            child: Icon(
                              Icons.horizontal_rule_rounded,
                              size: 40,
                              color: Colors.grey,
                            ))),
                    Positioned(
                      left: 210,
                      top: 28,
                      child: InkWell(
                        onTap: () {},
                        child: Container(
                          clipBehavior: Clip.hardEdge,
                          width: 130,
                          height: 62,
                          decoration: const BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(0),
                                topRight: Radius.circular(10),
                                bottomRight: Radius.circular(10),
                                bottomLeft: Radius.circular(0),
                              )),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  "Donate Us",
                                  style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold),
                                ),
                                const Icon(
                                  Icons.verified_user_rounded,
                                  color: Color(0xFFF6F2E7),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                        top: 100,
                        left: 20,
                        child: Text(
                          "Description",
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: Colors.white60),
                        )),
                    Positioned(
                        top: 140,
                        left: 20,
                        child: SizedBox(
                            width: 330,
                            child: Text(
                              "The markup language called wikitext, also known as wiki markup or wikicode, consists of the syntax and keywords used by the MediaWiki software to format a page. (Note the lowercase spelling of these terms.)[a] To learn how to see this hypertext markup, and to save an edit, see Help:Editing. Generally, coding can be copied and pasted, without writing new code. There is a short list of markup and tips at Help:Cheatsheet.",
                              style: GoogleFonts.figtree(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15,
                                  color:
                                      const Color(0xFFEBE9DA).withOpacity(0.8)),
                            ))),
                    Positioned(
                      top: 25,
                      left: 8,
                      child: SizedBox(
                        width: 202,
                        height: 65,
                        child: ListView(
                          physics: const NeverScrollableScrollPhysics(),
                          reverse: true,
                          children: <Widget>[
                            TextFormField(
                              decoration: InputDecoration(
                                  label: Text(
                                    "To ${hswid[index].nameOfKraft}",
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                  hintText: ("₹1000"),
                                  border: const OutlineInputBorder(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      topRight: Radius.circular(0),
                                      bottomRight: Radius.circular(0),
                                      bottomLeft: Radius.circular(10),
                                    ),
                                  )),
                              keyboardType: TextInputType.number,
                              expands: false,
                            ),
                          ].reversed.toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      );
}
