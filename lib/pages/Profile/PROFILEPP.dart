import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:ngokraft/subPages/gallery.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import '../../data_classes/GRdatabase.dart';

class Profile extends StatefulWidget {
  Profile({Key? key}) : super(key: key);

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(children: [
          buildSlidingUpPanel(context),
          Positioned(
            top: 650,
            left: 240,
            child: Container(
              width: 120,
              height: 50,
              decoration: BoxDecoration(
                  boxShadow: [BoxShadow(
                    color: Colors.black.withOpacity(1),
                    spreadRadius: 10,
                    blurRadius: 10,
                    offset: const Offset(0,3),
                  )],
                  color: Colors.green, borderRadius: BorderRadius.circular(30)),
              child: Center(
                  child: Text(
                    "Donate Us",
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold, fontSize: 15),
                  )),
            ),
          ),
          Positioned(
            top: 200,
            left: 240,
            child: Container(
              width: 100,
              height: 30,
              decoration: BoxDecoration(
                  boxShadow: [BoxShadow(
                    color: Colors.black.withOpacity(1),
                    spreadRadius: 10,
                    blurRadius: 10,
                    offset: const Offset(0,3),
                  )],
                  color: Colors.green, borderRadius: BorderRadius.circular(30)),
              child: Center(
                  child: Text(
                    "Follow",
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold, fontSize: 15),
                  )),
            ),
          )
        ]),
      ),
    );
  }

  SlidingUpPanel buildSlidingUpPanel(BuildContext context) {
    return SlidingUpPanel(
          maxHeight: MediaQuery.of(context).size.height * 0.6,
          minHeight: MediaQuery.of(context).size.height * 0.6,
          parallaxEnabled: true,
          parallaxOffset: 0.5,
          body: MiddleVertScroll(),
          panelBuilder: (controller) => PanelWidget(
            controller: controller,
          ),
          color: Colors.black,
          panel: Column(
            children: [
              TabBar(
                  controller: _tabController,
                  dividerColor: Colors.white,
                  // indicator: BoxDecoration(borderRadius: BorderRadius.circular(3),color: Color(0xFFF6F3DE),),
                  physics: const BouncingScrollPhysics(),
                  indicatorSize: TabBarIndicatorSize.label,
                  indicatorColor: const Color(0xFFF6F3DE),
                  isScrollable: true,
                  labelColor: const Color(0xFFF6F3DE),
                  tabs: const [
                    Tab(
                      text: 'About',
                    ),
                    Tab(
                      text: 'Gallery',
                    )
                  ]),
              Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          children: [
                            const SizedBox(
                              height: 20,
                            ),
                            Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Motto",
                                      style: GoogleFonts.poppins(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      "We aim to save our planet by growing more and more trees",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    Text(
                                      "We aim to save our planet by growing more and more trees",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("Established on",
                                        style: GoogleFonts.poppins(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color:
                                            Colors.white.withOpacity(0.8))),
                                    Text(
                                      "1989",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("Age Limit",
                                        style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color:
                                            Colors.white.withOpacity(0.8))),
                                    Text(
                                      "15",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("Government Verified",
                                        style: GoogleFonts.poppins(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color:
                                            Colors.white.withOpacity(0.8))),
                                    Text(
                                      "Yes",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("Gmail",
                                        style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color:
                                            Colors.white.withOpacity(0.8))),
                                    Text(
                                      "paryavaranamitra@gmail.com",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("Website",
                                        style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                      "www.parayavaranamitra.com",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("Top Members",
                                        style: GoogleFonts.poppins(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                      "MD -Sumit Panth",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    Text(
                                      "Chairman -Sumit Panth",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    Text(
                                      "Assistant -Sumit Panth",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    Text(
                                      "Vice President -Sumit Panth",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("Registered With",
                                        style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                      "Registered Number",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("Type",
                                        style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                      "Trust(Non-Government)",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("Registration Number",
                                        style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                      "6546531545",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("Unique id",
                                        style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                      "UA/2018/0187592",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("City of registration",
                                        style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                      "Roorkee",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("Act Name",
                                        style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                      "SR Act - XXL, 1860",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("State of Registration",
                                        style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                      "UTTRAKHAND",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("Operational Cities",
                                        style: GoogleFonts.poppins(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                      "10",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("Sector/Key issues",
                                        style: GoogleFonts.poppins(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                      "Human Rights Labour & Employment, Micro Finance and drinking water",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text("About Us",
                                        style: GoogleFonts.poppins(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                      "We aim to save our planet by growing moreand more trees.Plants are one of five big groups (kingdoms) of living things. They are autotrophic eukaryotes, which means they have complex cells, and make their own food. Usually they cannot move (not counting growth).Plants include familiar types such as trees, herbs, bushes, grasses, vines, ferns, mosses, and green algae. The scientific study of plants, known as botany, has identified about 350,000 extant (living) species of plants. Fungi and non-green algae are not classified as plants.Most plants grow in the ground, with stems in the air and roots below the surface. Some float on water. The root part absorbs water and some nutrients the plant needs to live and grow. These climb the stem and reach the leaves. The evaporation of water from pores in the leaves pulls water through the plant. This is called transpiration.A plant needs sunlight, carbon dioxide, minerals and water to make food by photosynthesis. A green substance in plants called chlorophyll traps the energy from the Sun needed to make food. Chlorophyll is mostly found in leaves, inside plastids, which are inside the leaf cells. The leaf can be thought of as a food factory. Leaves of plants vary in shape and size, but they are always the plant organ best suited to capture solar energy. Once the food is made in the leaf, it is transported to the other parts of the plant such as stems and roots.[5][6]The word  can also mean the action of putting something in the ground. For example, farmers plant seeds in the field.Plants are one of five big groups (kingdoms) of living things. They are autotrophic eukaryotes, which means they have complex cells, and make their own food. Usually they cannot move (not counting growth).Plants include familiar types such as trees, herbs, bushes, grasses, vines, ferns, mosses, and green algae. The scientific study of plants, known as botany, has identified about 350,000 extant (living) species of plants. Fungi and non-green algae are not classified as plants.Most plants grow in the ground, with stems in the air and roots below the surface. Some float on water. The root part absorbs water and some nutrients the plant needs to live and grow. These climb the stem and reach the leaves. The evaporation of water from pores in the leaves pulls water through the plant. This is called transpiration.A plant needs sunlight, carbon dioxide, minerals and water to make food by photosynthesis. A green substance in plants called chlorophyll traps the energy from the Sun needed to make food. Chlorophyll is mostly found in leaves, inside plastids, which are inside the leaf cells. The leaf can be thought of as a food factory. Leaves of plants vary in shape and size, but they are always the plant organ best suited to capture solar energy. Once the food is made in the leaf, it is transported to the other parts of the plant such as stems and roots.[5][6]The word  can also mean the action of putting something in the ground. For example, farmers plant seeds in the field.Plants are one of five big groups (kingdoms) of living things. They are autotrophic eukaryotes, which means they have complex cells, and make their own food. Usually they cannot move (not counting growth).Plants include familiar types such as trees, herbs, bushes, grasses, vines, ferns, mosses, and green algae. The scientific study of plants, known as botany, has identified about 350,000 extant (living) species of plants. Fungi and non-green algae are not classified as plants.Most plants grow in the ground, with stems in the air and roots below the surface. Some float on water. The root part absorbs water and some nutrients the plant needs to live and grow. These climb the stem and reach the leaves. The evaporation of water from pores in the leaves pulls water through the plant. This is called transpiration.A plant needs sunlight, carbon dioxide, minerals and water to make food by photosynthesis. A green substance in plants called chlorophyll traps the energy from the Sun needed to make food. Chlorophyll is mostly found in leaves, inside plastids, which are inside the leaf cells. The leaf can be thought of as a food factory. Leaves of plants vary in shape and size, but they are always the plant organ best suited to capture solar energy. Once the food is made in the leaf, it is transported to the other parts of the plant such as stems and roots.[5][6]The word  can also mean the action of putting something in the ground. For example, farmers plant seeds in the field.Plants are one of five big groups (kingdoms) of living things. They are autotrophic eukaryotes, which means they have complex cells, and make their own food. Usually they cannot move (not counting growth).Plants include familiar types such as trees, herbs, bushes, grasses, vines, ferns, mosses, and green algae. The scientific study of plants, known as botany, has identified about 350,000 extant (living) species of plants. Fungi and non-green algae are not classified as plants.Most plants grow in the ground, with stems in the air and roots below the surface. Some float on water. The root part absorbs water and some nutrients the plant needs to live and grow. These climb the stem and reach the leaves. The evaporation of water from pores in the leaves pulls water through the plant. This is called transpiration.A plant needs sunlight, carbon dioxide, minerals and water to make food by photosynthesis. A green substance in plants called chlorophyll traps the energy from the Sun needed to make food. Chlorophyll is mostly found in leaves, inside plastids, which are inside the leaf cells. The leaf can be thought of as a food factory. Leaves of plants vary in shape and size, but they are always the plant organ best suited to capture solar energy. Once the food is made in the leaf, it is transported to the other parts of the plant such as stems and roots.[5][6]The word can also mean the action of putting something in the ground. For example, farmers plant seeds in the field.Plants are one of five big groups (kingdoms) of living things. They are autotrophic eukaryotes, which means they have complex cells, and make their own food. Usually they cannot move (not counting growth).Plants include familiar types such as trees, herbs, bushes, grasses, vines, ferns, mosses, and green algae. The scientific study of plants, known as botany, has identified about 350,000 extant (living) species of plants. Fungi and non-green algae are not classified as plants.Most plants grow in the ground, with stems in the air and roots below the surface. Some float on water. The root part absorbs water and some nutrients the plant needs to live and grow. These climb the stem and reach the leaves. The evaporation of water from pores in the leaves pulls water through the plant. This is called transpiration.A plant needs sunlight, carbon dioxide, minerals and water to make food by photosynthesis. A green substance in plants called chlorophyll traps the energy from the Sun needed to make food. Chlorophyll is mostly found in leaves, inside plastids, which are inside the leaf cells. The leaf can be thought of as a food factory. Leaves of plants vary in shape and size, but they are always the plant organ best suited to capture solar energy. Once the food is made in the leaf, it is transported to the other parts of the plant such as stems and roots.[5][6]The word can also mean the action of putting something in the ground. For example, farmers plant seeds in the field.",
                                      style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withOpacity(0.8)),
                                    ),
                                  ],
                                ))
                          ],
                        ),
                      ),
                      MasonryGridView.count(
                        crossAxisCount: 2,
                        mainAxisSpacing: 8,
                        physics: const BouncingScrollPhysics(),
                        crossAxisSpacing: 8,
                        itemCount: posts.length,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.network(
                                  posts[index].imageUrl,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ))
            ],
          ),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
        );
  }

  Stack MiddleVertScroll() {
    return Stack(
      children: [
        Positioned(
            left: 60, child: Lottie.asset('assets/127223-autumn-plants.json')),
        const Positioned(
          top: 80,
          left: 30,
          child: CircleAvatar(
            backgroundColor: Colors.transparent,
            backgroundImage: AssetImage("assets/bg.jpg"),
            radius: 35,
          ),
        ),
        Positioned(
          top: 70,
          left: 120,
          child: SizedBox(
            width: 245,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Texas Foundation Educative Society of Social Welfare",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      fontSize: 18),
                ),
                Text(
                  "U.S.A California STH WH",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.8)),
                ),
              ],
            ),
          ),
        ),
        Positioned(
            top: 190,
            left: 20,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "17K",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                  ),
                ),
                Text(
                  "Volunteers",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                )
              ],
            )),
        Positioned(
          top: 190,
          left: 130,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "15000",
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w800, fontSize: 20),
              ),
              Text(
                "Followers",
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              )
            ],
          ),
        ),
      ],
    );
  }
}

class PanelWidget extends StatelessWidget {
  final ScrollController controller;
  PanelWidget({Key? key, required this.controller}) : super(key: key);
  int likeCount = 17;
  int index = 5;
  bool isLiked = true;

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
              ],
            ),
          ),
        )
      ],
    ),
  );
}
