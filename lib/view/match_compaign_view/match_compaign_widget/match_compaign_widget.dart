import 'package:task/export.dart';

Widget campaignCard({
  required String image,
  required String title,
  required String subtitle,
  required List<String> tags,
  VoidCallback? onTap,
}) {
  const double imageSize = 100;

  return InkWell(
    onTap: onTap,
    child: Padding(
      padding:  EdgeInsets.symmetric(vertical: 8.h,horizontal: 8.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              image,
              width: imageSize.w,
              height: imageSize.h,
              fit: BoxFit.cover,
            ),
          ),horizontalSpacer(8),
          SizedBox(
            height: imageSize,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customText(
                  text: title,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: AppColors.grey,

                ),
                verticalSpacer(4),
                SizedBox(
                  width: 220.w,
                  child: customText(
                    text: subtitle,
                    maxLine: 1,
                    textFlow: TextOverflow.ellipsis,
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: AppColors.grey,
                  ),
                ),
               Spacer(),
                SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: tags.map((t) {
                      return Container(
                        padding:  EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: AppColors.purpleShade.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        child: customText(
                          text: t,
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: AppColors.purpleShade,
                        ),
                      );
                    }).toList(),
                  ),
                ),
                verticalSpacer(8),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
