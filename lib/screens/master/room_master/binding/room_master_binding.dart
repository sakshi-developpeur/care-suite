import 'package:get/get.dart';
import '../controller/room_master_controller.dart';

class RoomMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoomMasterController>(() => RoomMasterController());
  }
}
