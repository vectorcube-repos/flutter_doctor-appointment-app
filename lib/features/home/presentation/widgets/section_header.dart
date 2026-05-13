import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    required this.title,
    required this.onTap,
    this.showAction = true,
    super.key,
  });

  final String title;
  final VoidCallback onTap;
  final bool showAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1F2228),
          ),
        ),
        if (showAction)
          GestureDetector(
            onTap: onTap,
            child: Row(
              children: [
                Text(
                  'See All',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: const Color(0xFF50545B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 2.w),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 12.sp,
                  color: const Color(0xFF50545B),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
