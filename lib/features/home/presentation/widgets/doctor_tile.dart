import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:doctor_appointment_app/features/home/domain/entities/doctor.dart';

const Color _kSkyBlue = Color(0xFF4A9EC7);

class DoctorTile extends StatelessWidget {
  const DoctorTile({
    required this.doctor,
    this.imagePath,
    this.onBookNowTap,
    super.key,
  });

  final Doctor doctor;
  final String? imagePath;
  final VoidCallback? onBookNowTap;

  static Color _avatarColorFor(String name) {
    final hash = name.hashCode.abs();
    const colors = [
      Color(0xFFDA5A94),
      Color(0xFF4A9EC7),
      Color(0xFF8C9EFF),
      Color(0xFF4CAF50),
      Color(0xFFFF9800),
    ];
    return colors[hash % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: const Color(0xFFE7EDF2)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF102A3A).withValues(alpha: 0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 94.w,
            height: 112.h,
            decoration: BoxDecoration(
              color: const Color(0xFFEFF5F8),
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: const Color(0xFFE2EAF0)),
            ),
            clipBehavior: Clip.antiAlias,
            child: imagePath != null
                ? Image.asset(
                    imagePath!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: _avatarColorFor(doctor.name),
                      child: Icon(
                        Icons.person,
                        size: 40.sp,
                        color: Colors.white,
                      ),
                    ),
                  )
                : Container(
                    color: _avatarColorFor(doctor.name),
                    child: Icon(Icons.person, size: 40.sp, color: Colors.white),
                  ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctor.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16.5.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1E2126),
                  ),
                ),
                SizedBox(height: 8.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 3.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEAF4F9),
                              borderRadius: BorderRadius.circular(99.r),
                            ),
                            child: Text(
                              doctor.department,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: const Color(0xFF2C6B86),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Row(
                            children: [
                              Icon(
                                Icons.star_rounded,
                                color: const Color(0xFFF8BF2A),
                                size: 16.sp,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                '${doctor.currentReview} (${doctor.totalReviews})',
                                style: TextStyle(
                                  fontSize: 11.5.sp,
                                  color: const Color(0xFF3A3D43),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10.w),
                    SizedBox(
                      width: 112.w,
                      child: GestureDetector(
                        onTap: onBookNowTap,
                        child: Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 10.h,
                          ),
                          decoration: BoxDecoration(
                            color: _kSkyBlue,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Text(
                            'Book now',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
