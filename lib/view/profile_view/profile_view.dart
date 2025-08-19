import 'package:task/export.dart';


class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final ProfileController controller = Get.put(ProfileController());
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
            children: [
              verticalSpacer(60),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(

                    children: [
                      customText(text: "안녕하세요,", fontWeight: FontWeight.w500, fontSize: 20, color: AppColors.grey),
                      customText(text: "홍길동님", fontWeight: FontWeight.w600, fontSize: 28, color: AppColors.grey)
                    ],
                  ),
          Obx(
                () => GestureDetector(
              onTap: () {
                controller.pickImage();
              },
              child: CircleAvatar(
                radius: 45,
                backgroundColor: AppColors.forestGrey,
                backgroundImage: controller.selectedImage.value != null
                    ? FileImage(controller.selectedImage.value!)
                    : null,
                child: controller.selectedImage.value == null
                    ? Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      AppImages.camera,
                      fit: BoxFit.contain,
                      height: 16.h,
                      width: 16.w,
                    ),
                    customText(
                      text: "이미지 등록",
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: AppColors.grey,
                    )
                  ],
                ) : null,
              ),
            ),
          )
                ],
              ),
              verticalSpacer(12),
              Container(
               height: 150.h,
               decoration: BoxDecoration(
                 color: AppColors.whiteShade,
                 border: Border.all(color: AppColors.offWhite, width: 1.w),
                 borderRadius: BorderRadius.circular(8.r)
               ),
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 12.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: customText(
                              text: "나의 캠페인",
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: AppColors.grey,
                            ),
                          ),
                          GestureDetector(
                            onTap: (){
                              Get.toNamed(AppRoutes.favorites);
                            },
                            child: SvgPicture.asset(
                              AppImages.arrow,
                              height: 20.h,
                              width: 20.w,
                              fit: BoxFit.scaleDown,
                            ),
                          ),
                        ],
                      ),
                      verticalSpacer(12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              customText(
                                text: "0",
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                                color: AppColors.purpleShade,
                              ),   customText(
                                text: "신청",
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: AppColors.grey,
                              ),
                            ],
                          ),
                          SvgPicture.asset(AppImages.arrow,color: AppColors.forestGrey,),
                          Column(
                            children: [
                              customText(
                                text: "0",
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                                color: AppColors.purpleShade,
                              ),   customText(
                                text: "신청",
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: AppColors.grey,
                              ),
                            ],
                          ),
                          SvgPicture.asset(AppImages.arrow,color: AppColors.forestGrey,),
                          Column(
                            children: [
                              customText(
                                text: "0",
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                                color: AppColors.purpleShade,
                              ),   customText(
                                text: "신청",
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: AppColors.grey,
                              ),
                            ],
                          ),
                        ],
                      )


                  ],

                  ),
                ),
             ),

             profileInfoTile(context: context, image: AppImages.user, title: "내 정보", onPressed: (){
               Get.toNamed(AppRoutes.myInfo);
             }, isDivider: true),
             profileInfoTile(context: context, image: AppImages.note, title: "공지사항", onPressed: (){}, isDivider: true),
             profileInfoTile(context: context, image: AppImages.messages, title: "1:1문의", onPressed: (){}, isDivider: true),
             profileInfoTile(context: context, image: AppImages.faqs, title: "FAQ", onPressed: (){}, isDivider: true),
             profileInfoTile(context: context, image: AppImages.legals, title: "약관 및 정책", onPressed: (){}, isDivider: true),
             profileInfoTile(context: context, image: AppImages.logout, title: "로그아웃", onPressed: (){}, isDivider: true),
             profileInfoTile(context: context, image: AppImages.delete, title: "회원탈퇴", onPressed: (){}, isDivider: true),
            ],
          ),
        ),
      ),
    );
  }
}
