import 'package:task/export.dart';
Widget profileInfoTile(
    {
      required BuildContext context,
      String? isSvg,
      required String image,
      required String title,
      required Function() onPressed,
      required bool isDivider,
    }) {
  return GestureDetector(
    onTap: onPressed,
    child: Column(
      children: [
        verticalSpacer(10),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
          child: Row(
            children: [
            SvgPicture.asset(
                image,
                height: 20.h,
                width: 20.w,
                fit: BoxFit.scaleDown,
              ),
              Expanded(
                child: Padding(
                  padding:  EdgeInsets.only(left: 8.w),
                  child: customText(
                    text: title,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: AppColors.grey,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onPressed,
                child: SvgPicture.asset(
                  AppImages.arrow,
                  height: 20.h,
                  width: 20.w,
                  fit: BoxFit.scaleDown,
                ),
              ),
            ],
          ),
        ),
        verticalSpacer(10),
        if (isDivider)
          Container(
            height: 1.h,
            width: 314.w,
            color: AppColors.forestGrey,
          ),
      ],
    ),
  );
}