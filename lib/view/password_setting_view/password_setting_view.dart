import 'package:task/export.dart';


class PasswordSettingsView extends StatelessWidget {
   PasswordSettingsView({super.key});
  final PasswordSettingViewModel controller = Get.find<PasswordSettingViewModel>();

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.dark,
      statusBarColor: AppColors.white,
      systemNavigationBarColor: AppColors.white,
    ));

    return Scaffold(
      appBar: null,
      backgroundColor: AppColors.white,
      body:SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child:GetBuilder<PasswordSettingViewModel>(
              builder: (controller) {
              return Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    verticalSpacer(50),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () => Get.back(),
                            child: SvgPicture.asset(
                              AppImages.backArrow,
                              fit: BoxFit.contain,
                              height: 24.h,
                              width: 24.w,
                            ),
                          ),
                          verticalSpacer(18),
                          customText(
                            text: "비밀번호 설정",
                            fontWeight: FontWeight.w600,
                            fontSize: 28,
                            color: AppColors.grey,
                          ),
                          verticalSpacer(20),

                          customText(
                              text: "현재 비밀번호",
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: AppColors.grey),
                          verticalSpacer(4),
                          customTextField(
                            width: 335,
                            context: context,
                            controller: controller.password,
                            hintText: "현재 비밀번호 입력",
                            validator: (val) => Validators.requiredField(val,
                                fieldName: "현재 비밀번호"),
                            borderRadius: 8, keyboardType: TextInputType.text,
                          ),
                          verticalSpacer(12),

                          // New Password
                          customText(
                              text: "새 비밀번호",
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: AppColors.grey),
                          verticalSpacer(4),
                          customTextField(
                            width: 335,
                            keyboardType: TextInputType.text,
                            context: context,
                            controller: controller.newPassword,
                            hintText: "새 비밀번호 입력",
                            validator: Validators.password,

                            borderRadius: 8,
                          ),
                          verticalSpacer(12),
                          customText(
                              text: "새 비밀번호 확인",
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: AppColors.grey),
                          verticalSpacer(4),
                          customTextField(
                            width: 335,
                            context: context,
                            keyboardType: TextInputType.text,
                            controller: controller.confirmPassword,
                            hintText: "새 비밀번호 다시 입력",
                            validator: (val) {
                              if (val == null || val.isEmpty) {
                                return "비밀번호 확인을 입력하세요";
                              }
                              if (val != controller.newPassword.text) {
                                return "비밀번호가 일치하지 않습니다";
                              }
                              return null;
                            },
                            borderRadius: 8,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h),
        child: GetBuilder<PasswordSettingViewModel>(
            builder: (controller) {
          return customButton(
            context: context,
            text: "저장하기",
            width: 335,
            fontSize: 14,
            height: 52,
            borderColor: Colors.transparent,
            bgColor: controller.isFormValid
                ? AppColors.purpleShade
                : AppColors.forestGrey,
            fontColor: AppColors.whiteShade,
            borderRadius: 8,
            isCircular: true,
            fontWeight: FontWeight.w500,
            onPressed: () {
              controller.validateForm();
              if (controller.isFormValid) {
                Get.snackbar(
                  "Successfully",
                  "Submitting data..",
                  colorText: AppColors.whiteShade,
                  backgroundColor: AppColors.purpleShade,
                  borderRadius: 12,
                );
                Get.back();
                Get.back();
              } else {
                Get.snackbar(
                  "Error",
                  "Validation failed!",
                  colorText: AppColors.whiteShade,
                  backgroundColor: Colors.red,
                  borderRadius: 12,
                );

              }
            },
          );
        }),
      ),

    );
  }
}

