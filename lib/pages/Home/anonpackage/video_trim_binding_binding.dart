import 'package:get/get.dart';
import 'package:ngokraft/pages/Home/anonpackage/video_trim_controller.dart';


class VideoTrimBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VideoTrimController>(
      () => VideoTrimController(),
    );
  }
}
