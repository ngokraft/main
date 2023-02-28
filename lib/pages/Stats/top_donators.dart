import 'package:flutter/material.dart';
import 'package:ngokraft/pages/Stats/shimmer_top_donators.dart';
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
                slivers: [
                  SliverAppBar(
                    automaticallyImplyLeading: false,
                    shadowColor: Colors.transparent,
                    backgroundColor: const Color(0xfff171717),
                    title: Shimmer.fromColors(
                      baseColor: Colors.yellowAccent,
                      highlightColor: Colors.pinkAccent,
                      child: const Text(
                        "Global Ranks",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    elevation: 0,
                    expandedHeight: 20,
                    pinned: false,
                    floating: true,
                    snap: true,
                    flexibleSpace: const FlexibleSpaceBar(
                      stretchModes: [StretchMode.blurBackground],
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 20),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 0),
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
                              spreadRadius: 5,
                              blurRadius: 3,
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
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 0, horizontal: 0),
                                    visualDensity: const VisualDensity(
                                        horizontal: 0, vertical: -4),
                                    leading: Text(
                                      'Global Rank ${grstack[index].rank}',
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    trailing: const Icon(
                                      Icons.security,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ),
                                const Text(
                                  'Your Donated Amount',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  "₹${grstack[index].donatedAmount}",
                                  style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 30,
                                      fontWeight: FontWeight.w700),
                                ),
                                const Text(
                                  "Last donated on ",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  grstack[index].lstDonated,
                                ),
                                const SizedBox(
                                  height: 20,
                                )
                              ],
                            );
                          }),
                    ),
                  ),
                  SliverPadding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 20),
                    sliver: SliverToBoxAdapter(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Top Donators",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 21,
                                fontWeight: FontWeight.w600),
                          ),
                          InkWell(
                            onTap: () => RouteMe.refreshDonAnimation,
                            child: const Text(
                              "Refresh",
                              style: TextStyle(
                                color: Colors.blueAccent,
                                fontSize: 15,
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
                                radius: 27,
                              ),
                              title: ((index) == 0 ||
                                      (index + 1) == 2 ||
                                      (index + 1) == 3)
                                  ? Shimmer.fromColors(
                                      baseColor: Colors.white,
                                      highlightColor: const Color(0xFFEB8000),
                                      child: Text(grlist[index].name,
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 19,
                                              fontWeight: FontWeight.w600)),
                                    )
                                  : Text(grlist[index].name,
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 19,
                                          fontWeight: FontWeight.w600)),
                              subtitle: Text(grlist[index].dateTime,
                                  style: const TextStyle(
                                      color: Colors.grey, fontSize: 14)),
                              trailing: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0, horizontal: 5),
                                child: Column(
                                  children: [
                                    Text(
                                      "₹${grlist[index].amount}",
                                      style: const TextStyle(
                                          color: Color.fromARGB(
                                              1000, 207, 205, 193),
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    CircleAvatar(
                                      radius: 10,
                                      backgroundColor: ((index) == 0 ||
                                              (index + 1) == 2 ||
                                              (index + 1) == 3)
                                          ? Colors.blue
                                          : Colors.white,
                                      child: Text("${index + 1}",style: TextStyle(color: ((index) == 0 ||
                                          (index + 1) == 2 ||
                                          (index + 1) == 3)? Colors.white: Colors.black),),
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
