// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gowa_elmanhag_flutter/core/theming/app_colors.dart';
// import 'package:gowa_elmanhag_flutter/core/theming/app_text_styles.dart';

// class SubjectCard extends StatelessWidget {
//   const SubjectCard({
//     super.key,
//     this.onTap,
//     required this.subjectName,
//     required this.subjectIcon,
//     required this.cardColor,
//   });
//   final VoidCallback? onTap;
//   final String subjectName;
//   final IconData subjectIcon;
//   final Color cardColor;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           color: AppColors.lightGray100,
//           borderRadius: BorderRadius.circular(9.r),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisAlignment: MainAxisAlignment.center,
//           mainAxisSize: MainAxisSize.min,
//           spacing: 8,
//           children: [
//             CircleAvatar(
//               backgroundColor: cardColor.withOpacity(0.1),
//               radius: 20.sp,
//               child: Icon(subjectIcon, color: cardColor, size: 20.sp),
//             ),
//             Text(subjectName, style: AppTextStyles.w500_12()),
//           ],
//         ),
//       ),
//     );
//   }
// }
