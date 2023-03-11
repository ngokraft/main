import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
class Reels extends StatefulWidget {
  const Reels({Key? key}) : super(key: key);

  @override
  State<Reels> createState() => _ReelsState();
}

class _ReelsState extends State<Reels> {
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
        title:  Text("GSphere",
            style: TextStyle(
                color: Colors.white,
                fontSize: 26.sp,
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
            icon:  Icon(Icons.photo_camera_rounded,size: 26.sp,),
            color: Colors.white,
            splashRadius: 25,
          ),
          IconButton(
            onPressed: () {},
            icon:  Icon(
              CupertinoIcons.add_circled,
              color: Colors.white,
              size: 26.sp,),
            color: Colors.white,
            splashRadius: 25,
          )
        ],
      ),
      body: MiddleVertScroll(),
    );
  }

  Stack MiddleVertScroll() {
    return Stack(children: [
      PageView.builder(
          itemCount: 10,
          scrollDirection: Axis.vertical,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
              child: GestureDetector(
                child: Stack(children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(
                              'https://picsum.photos/id/${index + 1047}/800/1080')),
                    ),
                  ),
                  Positioned(
                      top: 613.h,
                      child: Container(
                        height: 120.h,
                        width: 360.w,
                        decoration: BoxDecoration(color:Colors.black.withOpacity(0.1)),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.h,vertical: 5.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                  width: 285.w,
                                  child: Text("Ashthalah Foundations",style: GoogleFonts.nunito(fontWeight: FontWeight.w800,fontSize: 20.sp,),overflow: TextOverflow.ellipsis,maxLines: 1,)),
                              Container(
                                  width: 285.w,
                                  child: Text("Giving meals to the street dog, and a healthy pet routine of all street animals of our city",style: GoogleFonts.nunito(fontWeight: FontWeight.w600,fontSize: 14.sp),overflow: TextOverflow.ellipsis,maxLines: 3,))
                            ],),
                        ),
                      )),
                  Positioned(
                    top: 400.h,
                    left: 291.w,
                    child: Column(
                      children: [
                        Icon(
                          Icons.share,
                          size: 28.sp,
                        ),
                        Text(
                          "Share",
                          style:
                          GoogleFonts.nunito(fontWeight: FontWeight.bold, fontSize: 15.sp),
                        ),
                        SizedBox(
                          height: 40.h,
                        ),
                        Icon(
                          CupertinoIcons.heart,
                          size: 28.sp,
                        ),
                        Text(
                          "Like",
                          style:
                          GoogleFonts.nunito(fontWeight: FontWeight.bold, fontSize: 15.sp),
                        ),
                        SizedBox(
                          height: 40.h,
                        ),
                        Icon(
                          Icons.comment,
                          size: 28.sp,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        CircleAvatar(
                          radius: 30.r,
                          backgroundColor: Colors.white,
                        ),
                      ],
                    ),

                  ),
                  Positioned(
                    top:690.h,
                    left: 280.w,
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
                ]),
              ),
            );
          }),
    ]);
  }
}
