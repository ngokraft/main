import 'package:get/get.dart';
import 'package:ngokraft/pages/Home/HomeScreen.dart';
import '../pages/Home/anonpackage/home_binding.dart';
import '../pages/Home/anonpackage/video_trim_binding_binding.dart';
import '../pages/Home/anonpackage/video_trim_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.VIDEO_TRIM_VIEW,
      page: () => const VideoTrimView(),
      binding: VideoTrimBinding(),
    ),
  ];
}
