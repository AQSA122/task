import 'package:task/export.dart';

Widget customTextField(
    {
      required BuildContext context,
      required TextEditingController controller,
      double? height,
      required double width,
      required String hintText,
      required TextInputType keyboardType,
      required double borderRadius,
      bool ? isRead,
      int? maxLines,
      void Function() ?onTap,
      void Function(String)? onChanged,
      FormFieldValidator<String>? validator,
      List<TextInputFormatter>? inputFormatters,

    }
    ) {
  return SizedBox(
            width: width.w,
            height: height?.h,
            child: TextFormField(
              onChanged:onChanged ,
              onTap: onTap,
              keyboardType: keyboardType,
              cursorColor: AppColors.blackShade,
              cursorRadius: const Radius.circular(0),
              controller: controller,
              autocorrect: true,
              maxLines: maxLines??1,
              validator: validator,
              inputFormatters: inputFormatters,
              style:
              TextStyle(
                  color: Colors.black,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  ),
              readOnly: isRead??false,
              decoration: InputDecoration(
                focusedBorder:  OutlineInputBorder(
                    borderSide:  BorderSide(color: isRead==true?Colors.transparent:AppColors.purpleShade),
                    borderRadius: BorderRadius.circular(borderRadius.r)
                ),
                enabledBorder: OutlineInputBorder(
                    borderSide:  BorderSide(color: AppColors.forestGrey),
                    borderRadius: BorderRadius.circular(borderRadius.r)
                ),
                border: OutlineInputBorder(
                    borderSide:  BorderSide(color: AppColors.forestGrey),
                    borderRadius: BorderRadius.circular(borderRadius.r)
                ),
                hintText:hintText,
                enabled: true,
                hintStyle: TextStyle(
                    color: AppColors.blackShade,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal),
                fillColor:AppColors.offWhite,
                contentPadding: EdgeInsets.symmetric(horizontal: 15.w,vertical: 10.h),
                filled: isRead==true?true:false,
              ),
            ));
}