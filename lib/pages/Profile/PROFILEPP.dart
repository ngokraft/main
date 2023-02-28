// import 'package:flutter/material.dart';
//
//
//
// class HomeScreen extends StatefulWidget {
//   @override
//   _HomeScreenState createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   final List<Map<String, String>> popular = [
//     {'img': 'assets/rain.jpg', "name": 'Rain Forest', "city": 'Costa Rica'},
//     {'img': 'assets/img2.jpg', "name": 'Lake Louise', "city": 'Canada'},
//     {'img': 'assets/pli.jpg', "name": 'Plitivice Lakes', "city": 'Croatia'},
//     {'img': 'assets/skydu.jpg', "name": 'Dubai', "city": 'UAE'},
//     {'img': 'assets/img3.jpg', "name": 'Effil Tower', "city": 'Paris'},
//     {'img': 'assets/pyr.jpg', "name": 'Pyramids', "city": 'Edypt'},
//     {'img': 'assets/img33.jpg', "name": 'island', "city": 'scandinavia'},
//     {'img': 'assets/biza.jpg', "name": 'Biza Tower', "city": 'Italy'},
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.white,
//         leading: const Icon(
//           Icons.menu,
//           color: Colors.black,
//         ),
//         actions: [
//           Container(
//             padding: const EdgeInsets.all(10),
//             height: 40,
//             child: Image.asset('assets/pp.jpg'),
//           ),
//         ],
//       ),
//       body: ListView(
//         children: [
//           const SizedBox(
//             height: 20,
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 40,
//                   width: MediaQuery.of(context).size.width,
//                   child: TextField(
//                     decoration: InputDecoration(
//                       prefixIcon: const Icon(
//                         Icons.search,
//                       ),
//                       border: const OutlineInputBorder(
//                         borderSide: BorderSide(
//                           width: 0,
//                           style: BorderStyle.none,
//                         ),
//                       ),
//                       filled: true,
//                       fillColor: Colors.grey[300],
//                       hintText: 'Search here...',
//                       contentPadding: const EdgeInsets.symmetric(vertical: 9),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 20,
//                 ),
//                 const Text(
//                   'Explore the world\nwith us!',
//                   style: TextStyle(
//                     color: Colors.black,
//                     fontSize: 30,
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 30,
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: const [
//                     Text(
//                       'New',
//                       style: TextStyle(color: Colors.black, fontSize: 17),
//                     ),
//                     Text(
//                       'Popular',
//                       style: TextStyle(color: Colors.red, fontSize: 17),
//                     ),
//                     Text(
//                       'Most Viewed',
//                       style: TextStyle(color: Colors.black, fontSize: 17),
//                     ),
//                     Text(
//                       'All places',
//                       style: TextStyle(color: Colors.black, fontSize: 17),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(
//                   height: 20,
//                 ),
//                 StaggeredGridView.countBuilder(
//                   shrinkWrap: true,
//                   scrollDirection: Axis.vertical,
//                   physics: const ScrollPhysics(),
//                   crossAxisCount: 4,
//                   itemCount: popular.length,
//                   itemBuilder: (BuildContext context, int index) => Stack(
//                     children: [
//                       ClipRRect(
//                         child: Image.asset(popular[index]['img']!),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       Positioned(
//                         bottom: 5,
//                         left: 10,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               popular[index]['name']!,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 20,
//                               ),
//                             ),
//                             Text(
//                               popular[index]['city']!,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 15,
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     ],
//                   ),
//                   staggeredTileBuilder: (int index) =>  StaggeredTile.fit(2),
//                   mainAxisSpacing: 10,
//                   crossAxisSpacing: 10,
//                 ),
//                 const SizedBox(
//                   height: 30,
//                 ),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:ngokraft/subPages/gallery.dart';

import '../../image_data.dart';

class Profile extends StatefulWidget {
  const Profile({Key? key}) : super(key: key);

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
        backgroundColor: Colors.black,
        body: BackgroundStack()
    );
  }
}

class BackgroundStack extends StatefulWidget {
  const BackgroundStack({Key? key}) : super(key: key);

  @override
  State<BackgroundStack> createState() => _BackgroundStackState();
}

class _BackgroundStackState extends State<BackgroundStack> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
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
              Positioned(
                top: 100,
                child: Scaffold(
                  body: SingleChildScrollView(
                      physics: BouncingScrollPhysics(),
                      child:Column(
                        children: [
                          Text("wrf"),
                        ],
                      )
                  ),
                ),
              )
            ]),
      ),
    );
  }
}


//
// class StandardGrid extends StatelessWidget {
//   const StandardGrid({required Key key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return GridView.builder(
//       itemCount: imageList.length,
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 3,
//         mainAxisSpacing: 8,
//         crossAxisSpacing: 8,
//       ),
//       itemBuilder: (context, index) => ImageCard(
//         imageData: imageList[index],
//       ),
//     );
//   }
// }
//
// class StandardStaggeredGrid extends StatelessWidget {
//   const StandardStaggeredGrid({required Key key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return StaggeredGridView.countBuilder(
//       crossAxisCount: 3,
//       itemCount: imageList.length,
//       itemBuilder: (context, index) => ImageCard(
//         imageData: imageList[index],
//       ),
//       staggeredTileBuilder: (index) => StaggeredTile.count(1, 1),
//       mainAxisSpacing: 8.0,
//       crossAxisSpacing: 8.0,
//     );
//   }
// }
//
// class InstagramSearchGrid extends StatelessWidget {
//   const InstagramSearchGrid({required Key key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return StaggeredGridView.countBuilder(
//       crossAxisCount: 3,
//       itemCount: imageList.length,
//       itemBuilder: (context, index) => ImageCard(
//         imageData: imageList[index],
//       ),
//       staggeredTileBuilder: (index) => StaggeredTile.count(
//           (index % 7 == 0) ? 2 : 1, (index % 7 == 0) ? 2 : 1),
//       mainAxisSpacing: 8.0,
//       crossAxisSpacing: 8.0,
//     );
//   }
// }
//
// class PinterestGrid extends StatelessWidget {
//   const PinterestGrid({required Key key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return StaggeredGridView.countBuilder(
//       crossAxisCount: 2,
//       itemCount: imageList.length,
//       itemBuilder: (context, index) => ImageCard(
//         imageData: imageList[index],
//       ),
//       staggeredTileBuilder: (index) => StaggeredTile.fit(1),
//       mainAxisSpacing: 8.0,
//       crossAxisSpacing: 8.0,
//     );
//   }
// }
//
// class ImageCard extends StatelessWidget {
//   const ImageCard({required this.imageData});
//
//   final ImageData imageData;
//
//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(16.0),
//       child: Image.network(imageData.imageUrl, fit: BoxFit.cover),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:lottie/lottie.dart';
// import 'package:ngokraft/subPages/gallery.dart';
//
// import '../../image_data.dart';
//
// class Profile extends StatefulWidget {
//   const Profile({Key? key}) : super(key: key);
//
//   @override
//   State<Profile> createState() => _ProfileState();
// }
//
// class _ProfileState extends State<Profile> {
//   @override
//   Widget build(BuildContext context) {
//     return const Scaffold(
//         backgroundColor: Colors.black,
//         body: BackgroundStack()
//     );
//   }
// }
//
// class BackgroundStack extends StatefulWidget {
//   const BackgroundStack({Key? key}) : super(key: key);
//
//   @override
//   State<BackgroundStack> createState() => _BackgroundStackState();
// }
//
// class _BackgroundStackState extends State<BackgroundStack> {
//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       child: Scaffold(
//         backgroundColor: Colors.black,
//         body: Stack(
//             children: [
//               Positioned(
//                   left: 60, child: Lottie.asset('assets/127223-autumn-plants.json')),
//               const Positioned(
//                 top: 80,
//                 left: 30,
//                 child: CircleAvatar(
//                   backgroundColor: Colors.transparent,
//                   backgroundImage: AssetImage("assets/bg.jpg"),
//                   radius: 35,
//                 ),
//               ),
//               Positioned(
//                 top: 70,
//                 left: 120,
//                 child: SizedBox(
//                   width: 245,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Texas Foundation Educative Society of Social Welfare",
//                         style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w700,
//                             color: Colors.white,
//                             fontSize: 18),
//                       ),
//                       Text(
//                         "U.S.A California STH WH",
//                         style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 12,
//                             color: Colors.white.withOpacity(0.8)),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Positioned(
//                   top: 190,
//                   left: 20,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Text(
//                         "17K",
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w800,
//                           fontSize: 20,
//                         ),
//                       ),
//                       Text(
//                         "Volunteers",
//                         style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//                       )
//                     ],
//                   )),
//               Positioned(
//                 top: 190,
//                 left: 130,
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Text(
//                       "15000",
//                       style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w800, fontSize: 20),
//                     ),
//                     Text(
//                       "Followers",
//                       style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//                     )
//                   ],
//                 ),
//               ),
//               Positioned(
//                 top: 100,
//                 child: Scaffold(
//                   body: SingleChildScrollView(
//                       physics: BouncingScrollPhysics(),
//                       child:Column(
//                         children: [
//                           Text("wrf"),
//                         ],
//                       )
//                   ),
//                 ),
//               )
//             ]),
//       ),
//     );
//   }
// }
//

//
// class StandardGrid extends StatelessWidget {
//   const StandardGrid({required Key key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return GridView.builder(
//       itemCount: imageList.length,
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 3,
//         mainAxisSpacing: 8,
//         crossAxisSpacing: 8,
//       ),
//       itemBuilder: (context, index) => ImageCard(
//         imageData: imageList[index],
//       ),
//     );
//   }
// }
//
// class StandardStaggeredGrid extends StatelessWidget {
//   const StandardStaggeredGrid({required Key key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return StaggeredGridView.countBuilder(
//       crossAxisCount: 3,
//       itemCount: imageList.length,
//       itemBuilder: (context, index) => ImageCard(
//         imageData: imageList[index],
//       ),
//       staggeredTileBuilder: (index) => StaggeredTile.count(1, 1),
//       mainAxisSpacing: 8.0,
//       crossAxisSpacing: 8.0,
//     );
//   }
// }
//
// class InstagramSearchGrid extends StatelessWidget {
//   const InstagramSearchGrid({required Key key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return StaggeredGridView.countBuilder(
//       crossAxisCount: 3,
//       itemCount: imageList.length,
//       itemBuilder: (context, index) => ImageCard(
//         imageData: imageList[index],
//       ),
//       staggeredTileBuilder: (index) => StaggeredTile.count(
//           (index % 7 == 0) ? 2 : 1, (index % 7 == 0) ? 2 : 1),
//       mainAxisSpacing: 8.0,
//       crossAxisSpacing: 8.0,
//     );
//   }
// }
//
// class PinterestGrid extends StatelessWidget {
//   const PinterestGrid({required Key key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return StaggeredGridView.countBuilder(
//       crossAxisCount: 2,
//       itemCount: imageList.length,
//       itemBuilder: (context, index) => ImageCard(
//         imageData: imageList[index],
//       ),
//       staggeredTileBuilder: (index) => StaggeredTile.fit(1),
//       mainAxisSpacing: 8.0,
//       crossAxisSpacing: 8.0,
//     );
//   }
// }
//
// class ImageCard extends StatelessWidget {
//   const ImageCard({required this.imageData});
//
//   final ImageData imageData;
//
//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(16.0),
//       child: Image.network(imageData.imageUrl, fit: BoxFit.cover),
//     );
//   }
// }



