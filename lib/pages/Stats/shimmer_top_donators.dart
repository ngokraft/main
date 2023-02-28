import 'package:flutter/material.dart';
import 'package:ngokraft/pages/Stats/top_donators.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shimmer_container/shimmer_container.dart';

class DonAnimation extends StatefulWidget {
  const DonAnimation({Key? key}) : super(key: key);
  @override
  State<DonAnimation> createState() => _DonAnimationState();
}


class _DonAnimationState extends State<DonAnimation> {
  @override
  void initState(){
    super.initState();
    loadScrn();
  }
  void loadScrn() async {
    await Future.delayed(const Duration(milliseconds: 1500),(){
      Navigator.pushAndRemoveUntil(context,MaterialPageRoute(builder: (context) =>  const TopDonorApp()),
            (Route<dynamic>route) => false,);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Scaffold(
          backgroundColor: const Color(0xfff171717),
          appBar: AppBar(
            backgroundColor: Colors.black,
            title: Shimmer.fromColors(
              baseColor: Colors.white10,
              highlightColor: const Color(0xffF9F9FB),
              child: const Text("Global Ranks",
                style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,),
              ),
            ),
          ),
          body: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  child: ShimmerContainer(
                    width:MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height /5,
                    baseColor: Colors.white10,
                    highlightColor: const Color(0xffF9F9FB),
                    radius: 20,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("Top Donators",style: TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.w600),),
                      Text('Your Rank',style: TextStyle(
                        color: Colors.blueAccent,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,)),
                    ],
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                        leading: Shimmer.fromColors
                          (baseColor: Colors.white10,
                            highlightColor: const Color(0xffF9F9FB),
                            child: const CircleAvatar(radius: 32,backgroundColor: Colors.grey,)),
                        title: const ShimmerContainer(
                            width: 10,
                            height: 20,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                        subtitle: const ShimmerContainer(
                            width: 10,
                            height: 10,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                      ),

                      ListTile(
                        leading: Shimmer.fromColors
                          (baseColor: Colors.white10,
                            highlightColor: const Color(0xffF9F9FB),
                            child: const CircleAvatar(radius: 32,backgroundColor: Colors.grey,)),
                        title: const ShimmerContainer(
                            width: 10,
                            height: 20,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                        subtitle: const ShimmerContainer(
                            width: 10,
                            height: 10,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                      ),

                      ListTile(

                        leading: Shimmer.fromColors
                          (baseColor: Colors.white10,
                            highlightColor: const Color(0xffF9F9FB),
                            child: const CircleAvatar(radius: 32,backgroundColor: Colors.grey,)),
                        title: const ShimmerContainer(
                            width: 10,
                            height: 20,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                        subtitle: const ShimmerContainer(
                            width: 10,
                            height: 10,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                      ),

                      ListTile(
                        leading: Shimmer.fromColors
                          (baseColor: Colors.white10,
                            highlightColor: const Color(0xffF9F9FB),
                            child: const CircleAvatar(radius: 32,backgroundColor: Colors.grey,)),
                        title: const ShimmerContainer(
                            width: 10,
                            height: 20,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                        subtitle: const ShimmerContainer(
                            width: 10,
                            height: 10,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                      ),

                      ListTile(
                        leading: Shimmer.fromColors
                          (baseColor: Colors.white10,
                            highlightColor: const Color(0xffF9F9FB),
                            child: const CircleAvatar(radius: 32,backgroundColor: Colors.grey,)),
                        title: const ShimmerContainer(
                            width: 10,
                            height: 20,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                        subtitle: const ShimmerContainer(
                            width: 10,
                            height: 10,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                      ),

                      ListTile(
                        leading: Shimmer.fromColors
                          (baseColor: Colors.white10,
                            highlightColor: const Color(0xffF9F9FB),
                            child: const CircleAvatar(radius: 32,backgroundColor: Colors.grey,)),
                        title: const ShimmerContainer(
                            width: 10,
                            height: 20,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                        subtitle: const ShimmerContainer(
                            width: 10,
                            height: 10,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                      ),

                      ListTile(
                        leading: Shimmer.fromColors
                          (baseColor: Colors.white10,
                            highlightColor: const Color(0xffF9F9FB),
                            child: const CircleAvatar(radius: 32,backgroundColor: Colors.grey,)),
                        title: const ShimmerContainer(
                            width: 10,
                            height: 20,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                        subtitle: const ShimmerContainer(
                            width: 10,
                            height: 10,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                      ),

                      ListTile(
                        leading: Shimmer.fromColors
                          (baseColor: Colors.white10,
                            highlightColor: const Color(0xffF9F9FB),
                            child: const CircleAvatar(radius: 32,backgroundColor: Colors.grey,)),
                        title: const ShimmerContainer(
                            width: 10,
                            height: 20,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                        subtitle: const ShimmerContainer(
                            width: 10,
                            height: 10,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                      ),

                      ListTile(
                        leading: Shimmer.fromColors
                          (baseColor: Colors.white10,
                            highlightColor: const Color(0xffF9F9FB),
                            child: const CircleAvatar(radius: 32,backgroundColor: Colors.grey,)),
                        title: const ShimmerContainer(
                            width: 10,
                            height: 20,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                        subtitle: const ShimmerContainer(
                            width: 10,
                            height: 10,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                      ),

                      ListTile(
                        leading: Shimmer.fromColors
                          (baseColor: Colors.white10,
                            highlightColor: const Color(0xffF9F9FB),
                            child: const CircleAvatar(radius: 32,backgroundColor: Colors.grey,)),
                        title: const ShimmerContainer(
                            width: 10,
                            height: 20,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                        subtitle: const ShimmerContainer(
                            width: 10,
                            height: 10,
                            baseColor: Colors.white10,
                            highlightColor: Color(0xffF9F9FB),
                            radius: 20
                        ),
                      ),

                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


