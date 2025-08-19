import 'package:task/export.dart';
class SplashView extends StatefulWidget {
  const SplashView({super.key});
  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 1), () {
     Get.toNamed(AppRoutes.myPage);
    });
  }
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      systemNavigationBarIconBrightness: Brightness.light,
      statusBarColor: AppColors.purple,
      systemNavigationBarColor: AppColors.purple,
    ));
    return Scaffold(
      backgroundColor: AppColors.purple,
      appBar: null,
      body: Center(
        child: customText(
            text: "My FlYN", fontWeight: FontWeight.w500, fontSize: 40, color: AppColors.white),
      ),
    );
  }
}
