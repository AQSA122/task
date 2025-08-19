

import 'package:task/export.dart';

Widget customButton(
    {required BuildContext context,
      required String text,
      required double fontSize,
      Function()? onPressed,
      double? width,
      required double height,
      required Color borderColor,
      required Color bgColor,
      required Color fontColor,
      required double borderRadius,
      required bool isCircular,
      required FontWeight fontWeight}) {
  return Container(
    width: width?.w,
    height: height.h,
    padding: EdgeInsets.zero,
    decoration: BoxDecoration(
        color: bgColor,
        borderRadius: isCircular
            ? BorderRadius.circular(borderRadius.r)
            : BorderRadius.only(
            bottomLeft: Radius.circular(borderRadius.r),
            bottomRight: Radius.circular(borderRadius.r)),
        border: Border.all(color: borderColor)),
    child: MaterialButton(
      focusElevation: 20,
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      highlightColor: Colors.transparent,
      child: customText(

        fontWeight: fontWeight,
        fontSize: fontSize.sp,
        color: fontColor, text: text,

      ),
    ),
  );
}

