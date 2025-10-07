import 'package:get/get.dart';
import '../api_provider/api_provider.dart';
import '../repositories/apirepository.dart';

Future<void> init() async {
  // Get.lazyPut(()=>ApiClient(appBaseUrl: "https://291cl634-8000.inc1.devtunnels.ms/api/"));
  // Get.lazyPut(()=>ApiClient(appBaseUrl: "http://157.245.109.206:8000/api/"));
  Get.lazyPut(
    () => ApiClient(appBaseUrl: "https://ventureconsultancyservices.com/hms/"),
  );
  //     Get.lazyPut(()=>ApiClient(appBaseUrl: "https://nsamparc.com/api/"));
  Get.lazyPut(() => ApiRepository(apiClient: Get.find()), fenix: true);
}
