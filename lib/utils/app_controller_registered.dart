
import 'package:get/get.dart';

import '../view_model/basic_info_view_model/basic_info_view_model.dart';
import '../view_model/matching_compaign_view_model/matching_compaign_view_model.dart';
import '../view_model/password_setting_view_model/password_setting_view_model.dart';


class AppBindings extends Bindings {
  @override
  void dependencies() {

    Get.put(BasicInfoController(), permanent: true);
    Get.put(PasswordSettingViewModel(), permanent: true);
    Get.put(MatchCampaignController(), permanent: true);

  }
}
