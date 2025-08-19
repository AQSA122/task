
import 'package:task/export.dart';
class BasicInfoView extends StatelessWidget {

  final BasicInfoController controller = Get.find<BasicInfoController>();

  BasicInfoView({super.key});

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
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: GetBuilder<BasicInfoController>(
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
                            text: "기본정보",
                            fontWeight: FontWeight.w600,
                            fontSize: 28,
                            color: AppColors.grey,
                          ),
                          verticalSpacer(20),
                          customText(
                              text: "아이디",
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: AppColors.grey),
                          verticalSpacer(4),
                          customTextField(
                              width: 335,
                              onChanged: (val) => controller.idController.text = val,
                              keyboardType: TextInputType.text,
                              context: context,
                              controller: controller.idController,
                              isRead: true,
                              hintText: "asdf123",
                              borderRadius: 8,
                            ),

                          verticalSpacer(12),
                          customText(
                              text: "이메일",
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: AppColors.grey),
                          verticalSpacer(4),
                          customTextField(  width: 335,
                                context: context,
                                onChanged: (val) => controller.emailController.text = val,
                                keyboardType: TextInputType.emailAddress,
                                controller: controller.emailController,
                                hintText: "naqsa122@gmail.com",
                                validator: Validators.email,
                                borderRadius: 8,
                              ),
                          verticalSpacer(12),
                          customText(
                              text: "휴대폰 번호",
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: AppColors.grey),
                          verticalSpacer(4),
                          SizedBox(
                            height: 60.h,
                            child: Row(
                              children: [
                                Expanded(
                                  child:  customTextField(
                                        width: 335,
                                        onChanged: (val) => controller.phoneController.text = val,
                                        keyboardType: TextInputType.phone,
                                        context: context,
                                        controller: controller.phoneController,
                                        hintText: "010-1234-5678",
                                        inputFormatters: [controller.phoneFormatter],
                                        validator: Validators.phone,
                                        borderRadius: 8,
                                      ),
                                ),
                                horizontalSpacer(8),
                                customButton(
                                  context: context,
                                  text: "변경하기",
                                  fontSize: 14,
                                  height: 52,
                                  borderColor: Colors.transparent,
                                  bgColor: AppColors.purpleShade,
                                  fontColor: AppColors.whiteShade,
                                  borderRadius: 8,
                                  isCircular: true,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                          ),
                          verticalSpacer(12),
                          customText(
                              text: "이름",
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: AppColors.grey),
                          verticalSpacer(4),
                          customTextField(
                                keyboardType: TextInputType.text,
                                onChanged: (val) => controller.nameController.text = val,
                                context: context,
                                width: 335,
                                controller: controller.nameController,
                                hintText: "장발산",
                                validator: (val) =>
                                    Validators.requiredField(val, fieldName: "이름"),
                                borderRadius: 8,
                              ),
                          verticalSpacer(12),
                          customText(
                              text: "인스타그램 아이디",
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: AppColors.grey),
                          verticalSpacer(4),
                          customTextField(
                                keyboardType: TextInputType.text,
                                context: context,
                                onChanged: (val) => controller.instaController.text = val,
                                width: 335,
                                controller: controller.instaController,
                                hintText: "ffkdo_sa",
                                validator: (val) => Validators.requiredField(val,
                                    fieldName: "인스타그램 아이디"),
                                borderRadius: 8,
                              ),
                          verticalSpacer(12),
                          customText(
                              text: "대표 작업 링크",
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: AppColors.grey),
                          verticalSpacer(4),
                          customTextField(
                                width: 335,
                                context: context,
                                onChanged: (val) => controller.linkController.text = val,
                                keyboardType: TextInputType.text,
                                controller: controller.linkController,
                                hintText: "http://example.com",
                                validator: Validators.url,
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
        child: GetBuilder<BasicInfoController>(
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
                  debugPrint("✅ Form is valid. Submitting data...");
                } else {
                  debugPrint("❌ Validation failed!");
                }
              },
            );
          },
        ),
      ),

    );
  }
}
