import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ngokraft/firebase_options.dart';
import 'package:ngokraft/pages/Stats/shimmer_top_donators.dart';
import 'package:ngokraft/pages/Stats/top_donators.dart';
import 'package:ngokraft/pages/Donation/donations_page.dart';
import 'package:ngokraft/pages/login/authenticationRepo.dart';
import 'package:ngokraft/pages/login/loginpage/login_page.dart';
import 'package:ngokraft/routes/mainRoutes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/internet_bloc.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
      .then((value) => Get.put(AuthenticationRepository()));
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => InternetBloc(),
      child: GetMaterialApp(
        theme: ThemeData(brightness: Brightness.dark),
        scrollBehavior: MyCustomScrollBehavior(),
        debugShowCheckedModeBanner: false,
        routes: {
          "/": (context) => LoginPage(),
          RouteMe.donationsPage: (context) => const TopDonorApp(),
          RouteMe.donationsPage: (context) => const ReorderListView(),
          RouteMe.refreshDonAnimation: (context) => const DonAnimation(),
        },
      ),
    );
  }
}

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child,
      ScrollableDetails details) {
    return child;
  }
}
