import 'package:get/get.dart';
import '../controller/room_type_master_controller.dart';

class RoomTypeMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoomTypeMasterController>(() => RoomTypeMasterController());
  }
}
