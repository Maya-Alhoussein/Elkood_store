import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app/theme/app_colors.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.fontSize,
    this.color,
    this.alignment,
    this.overflow,
    this.fontWeight,
    this.maxLines,
    this.height,
  });

  final String text;
  final double? fontSize;
  final Color? color;
  final TextAlign? alignment;
  final TextOverflow? overflow;
  final FontWeight? fontWeight;
  final int? maxLines;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: alignment,
      maxLines: maxLines,
      overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null),
      style: TextStyle(
        fontWeight: fontWeight,
        fontSize: fontSize ?? 16.sp,
        color: color ?? AppColors.textPrimary,
        height: height,
      ),
    );
  }
}
