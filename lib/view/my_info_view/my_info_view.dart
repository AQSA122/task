
import 'package:task/export.dart';
class MyInfoView extends StatefulWidget {
  const MyInfoView({super.key});

  @override
  State<MyInfoView> createState() => _MyInfoViewState();
}

class _MyInfoViewState extends State<MyInfoView> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarColor: AppColors.white,
      systemNavigationBarColor: AppColors.white,
    ));
    return Scaffold(
      appBar: null,
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment:CrossAxisAlignment.start,
            children: [
              verticalSpacer(60),
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 12.w),
                child: Column(
                  crossAxisAlignment:CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                onTap:(){
                  Get.back();
              },
                        child: SvgPicture.asset(AppImages.backArrow,fit: BoxFit.contain,height: 24.h,width: 24.w,)),
                    verticalSpacer(18),
                    customText(
                      text: "캠페인 매칭",
                      fontWeight: FontWeight.w600,
                      fontSize: 28,
                      color: AppColors.grey,

                    ),
                  ],
                ),
              ),
              verticalSpacer(12),
              infoTile(context: context, title: "기본 정보", onPressed: (){
                Get.toNamed(AppRoutes.basicInfo);
              }, isDivider: true),
              infoTile(context: context, title: "비밀번호 설정", onPressed: (){
                Get.toNamed(AppRoutes.passwordSettings);
              }, isDivider: true),
              infoTile(context: context, title: "관심 카테고리", onPressed: (){}, isDivider: true),
               ],
          ),
        ),
      ),
    );
  }
}
