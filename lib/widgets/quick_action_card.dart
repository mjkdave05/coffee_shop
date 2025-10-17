// import 'package:flutter/material.dart';
// import '../core/themes/app_theme.dart';
// import '../core/constants/app_constants.dart';

// class QuickActionCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final VoidCallback? onTap;
//   final Color? backgroundColor;
//   final Color? iconColor;
//   final Color? textColor;

//   const QuickActionCard({
//     super.key,
//     required this.icon,
//     required this.title,
//     this.onTap,
//     this.backgroundColor,
//     this.iconColor,
//     this.textColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final bgColor = backgroundColor ?? AppColors.warmBeige;
//     final icColor = iconColor ?? AppColors.primaryBrown;
//     final txColor = textColor ?? AppColors.onSurface;

//     return Card(
//       color: bgColor,
//       elevation: 2,
//       shadowColor: AppColors.shadow,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
//       ),
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(
//             horizontal: AppConstants.spacingM,
//             vertical: AppConstants.spacingL,
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 48,
//                 height: 48,
//                 decoration: BoxDecoration(
//                   color: AppColors.surface.withValues(alpha: 0.7),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(
//                   icon,
//                   color: icColor,
//                   size: AppConstants.iconSizeL,
//                 ),
//               ),
//               const SizedBox(height: AppConstants.spacingS),
//               Text(
//                 title,
//                 style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                   color: txColor,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 textAlign: TextAlign.center,
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }