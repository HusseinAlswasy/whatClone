// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gowa_elmanhag_flutter/core/theming/app_colors.dart';
// import 'package:gowa_elmanhag_flutter/core/theming/app_text_styles.dart';

// class CustomButton extends StatelessWidget {
//   const CustomButton({
//     super.key,
//     required this.buttonText,
//     required this.onPressed,
//     this.backgroundColor = AppColors.primary,
//     this.textColor = AppColors.background,
//   });
//   final String buttonText;
//   final VoidCallback onPressed;
//   final Color backgroundColor;
//   final Color textColor;

//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       style: ElevatedButton.styleFrom(
//         elevation: 0,
//         minimumSize: Size(double.infinity, 64.h),
//         padding: EdgeInsets.symmetric(vertical: 18, horizontal: 26),
//         backgroundColor: backgroundColor,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(64.r),
//         ),
//       ),
//       onPressed: onPressed,
//       child: Text(
//         buttonText,
//         style: AppTextStyles.w600_18().copyWith(color: textColor),
//       ),
//     );
//   }
// }
