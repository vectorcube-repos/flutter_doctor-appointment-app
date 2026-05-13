import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:doctor_appointment_app/features/home/domain/entities/department.dart';

const Color _kSkyBlue = Color(0xFF4A9EC7);

class SpecialtyCard extends StatelessWidget {
  const SpecialtyCard({required this.item, super.key});

  final Department item;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 106.w,
      height: 146.h,
      child: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: const Color(0xFFE7EDF2)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF132A38).withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Container(
                  width: double.infinity,
                  color: const Color(0xFFF2F6F9),
                  child: item.icon != null && item.icon!.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: item.icon!,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Icon(
                            Icons.medical_services_rounded,
                            color: _kSkyBlue,
                            size: 36.sp,
                          ),
                          errorWidget: (context, url, error) => Icon(
                            Icons.medical_services_rounded,
                            color: _kSkyBlue,
                            size: 36.sp,
                          ),
                        )
                      : Icon(
                          Icons.medical_services_rounded,
                          color: _kSkyBlue,
                          size: 36.sp,
                        ),
                ),
              ),
            ),
            SizedBox(height: 8.h),
            SizedBox(
              height: 34.h,
              child: Center(
                child: Text(
                  item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12.5.sp,
                    color: const Color(0xFF1E2A33),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.1,
                    height: 1.2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
