import 'package:task/export.dart';
import 'package:task/view/basic_info_view/basic_info_view.dart';
import 'package:task/view/my_info_view/my_info_view.dart';
import 'package:task/view/password_setting_view/password_setting_view.dart';
import 'package:task/view/profile_view/profile_view.dart';

class AppRoutes {
  static const splash = '/splash';
  static const myPage = '/myPage';
  static const favorites = '/favorites';
  static const myInfo = '/myInfo';
  static const basicInfo = '/basicInfo';
  static const passwordSettings = '/passwordSettings';

  static final routes = [
    GetPage(name: splash, page: () => SplashView()),
    GetPage(name: myPage, page: () => ProfileView()),
    GetPage(name: favorites, page: () => MatchCompaignView()),
    GetPage(name: myInfo, page: () => MyInfoView()),
    GetPage(name: basicInfo, page: () => BasicInfoView()),
    GetPage(name: passwordSettings, page: () => PasswordSettingsView()),
  ];
}
