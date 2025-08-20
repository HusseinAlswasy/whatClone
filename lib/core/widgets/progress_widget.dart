// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gowa_elmanhag_flutter/core/theming/app_colors.dart';
// import 'package:gowa_elmanhag_flutter/core/theming/app_text_styles.dart';

// class ProgressWidget extends StatelessWidget {
//   const ProgressWidget({super.key, required this.progress});

//   final double progress;

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: LinearProgressIndicator(
//             value: progress,
//             borderRadius: BorderRadius.circular(8.r),
//             backgroundColor: AppColors.orange200,
//             valueColor: AlwaysStoppedAnimation<Color>(AppColors.secondary),
//           ),
//         ),
//         SizedBox(width: 8.w),
//         Text(
//           '${(progress * 100).toStringAsFixed(0)}%',
//           style: AppTextStyles.w500_12().copyWith(color: AppColors.secondary),
//         ),
//       ],
//     );
//   }
// }
