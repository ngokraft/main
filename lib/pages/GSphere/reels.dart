import 'dart:async';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:like_button/like_button.dart';
import 'package:ngokraft/pages/Profile/profilePage.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import '../../data_classes/GRdatabase.dart';
import '../../routes/app_pages.dart';

class Reels extends StatefulWidget {
  const Reels({Key? key}) : super(key: key);

  @override
  State<Reels> createState() => _ReelsState();
}

class _ReelsState extends State<Reels> {
  // File? _video;
  // late VideoPlayerController _videoPlayerController;

  bool isLiked = false;
  int likeCount = 17;
  bool isHeartAnimating = false;

  pickVideo() async {
    final XFile? result = (await FilePicker.platform
        .pickFiles(type: FileType.video, allowCompression: false)) as XFile?;
    if (result != null) {
      File file = File(result.path);
      Get.toNamed(Routes.VIDEO_TRIM_VIEW, arguments: file);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: const Text("GSphere",
            style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
                shadows: <Shadow>[
                  Shadow(
                    offset: Offset(2, 2),
                    blurRadius: 50.0,
                    color: Colors.grey,
                  )
                ])),
        actions: [
          IconButton(
            onPressed: () => {},
            icon: const Icon(Icons.photo_camera_rounded),
            color: Colors.white,
            splashRadius: 25,
          ),
          IconButton(
            onPressed: () => pickVideo(),
            icon: const Icon(
              CupertinoIcons.add_circled,
              color: Colors.white,
            ),
            color: Colors.white,
            splashRadius: 25,
          )
        ],
      ),
      body: SlidingUpPanel(
        maxHeight: MediaQuery.of(context).size.height * 0.6,
        minHeight: MediaQuery.of(context).size.height * 0.07,
        parallaxEnabled: true,
        parallaxOffset: 0.5,
        body: MiddleVertScroll(),
        panelBuilder: (controller) => PanelWidget(
          controller: controller,
          isLiked: isLiked,
        ),
        color: Colors.black,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
      ),
    );
  }

  PageView MiddleVertScroll() {
    return PageView.builder(
        itemCount: 10,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 0, 100),
            child: GestureDetector(
              child: Stack(children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Colors.black),
                    image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(
                            'https://picsum.photos/id/${index + 1047}/800/1080')),
                  ),
                  child: Center(
                    child: Stack(
                      children: [
                        Container(
                          decoration: const BoxDecoration(),
                        ),
                        Opacity(
                          opacity: isHeartAnimating ? 1 : 0,
                          child: HeartAnimationWidget(
                            isAnimating: isHeartAnimating,
                            duration: const Duration(milliseconds: 700),
                            child: const Center(
                                child: Icon(
                              CupertinoIcons.heart_fill,
                              color: Colors.pinkAccent,
                              size: 100,
                            )),
                            onEnd: () =>
                                setState(() => isHeartAnimating = false),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                    top: 600,
                    left: 310,
                    child: LikeButton(
                      size: 35,
                      countPostion: CountPostion.bottom,
                      isLiked: isLiked,
                      likeCount: likeCount,
                      likeBuilder: (isLiked) {
                        const LikeButton();
                      },
                    )),
                Positioned(
                  top: 590,
                  left: 5,
                  child: Container(
                    width: 225,
                    height: 75,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: Colors.transparent,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: const [
                        Expanded(
                          child: Text(
                            "Saving 2000 dogs this month having a grand party asda hvyvhj hjvh jbh jbh jbui hjb hjbiukj jh",
                            style: TextStyle(fontSize: 16, shadows: <Shadow>[
                              Shadow(
                                  offset: Offset(2, 2),
                                  blurRadius: 40.0,
                                  color: Colors.grey)
                            ]),
                            overflow: TextOverflow.fade,
                            softWrap: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ]),
              onDoubleTap: () {
                setState(() {
                  isHeartAnimating = true;
                  isLiked = true;
                });
              },
            ),
          );
        });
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
                padding: const EdgeInsets.all(0.0),
                child: Stack(
                  children: [
                    Positioned(
                      top: 3,
                      left: 270,
                      child: InkWell(
                        child: Container(
                          height: 28,
                          width: 70,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              color: Colors.green,
                              boxShadow: [
                                BoxShadow(
                                    offset: const Offset(0, 4),
                                    blurRadius: 20,
                                    color: Colors.black.withOpacity(0.5))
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
                              "Follow",
                              style: GoogleFonts.poppins(
                                  color: const Color(0xFFFEFFED),
                                  fontWeight: FontWeight.w600),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 5,
                      left: 2,
                      child: CircleAvatar(
                        backgroundColor: Colors.transparent,
                        backgroundImage: AssetImage(hswid[index].logoOfKraft),
                        radius: 25,
                      ),
                    ),
                    Positioned(
                      top: 2,
                      left: 60,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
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
                                    fontSize: 15,
                                    color: const Color(0xFFF3F0DF),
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
                  ],
                ),
              ),
            )
          ],
        ),
      );
}
