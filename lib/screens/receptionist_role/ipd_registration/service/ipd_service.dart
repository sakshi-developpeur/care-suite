import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/ipd_model.dart';

class IpdService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  Future<IpdResponse?> getIpdData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getIpdData);

      if (response.statusCode == 200 ) {
        return IpdResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching IPD data: $e');
      return null;
    }
  }
}
