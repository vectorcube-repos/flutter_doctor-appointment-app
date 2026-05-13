import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorCardWidget extends StatelessWidget {
  const DoctorCardWidget({
    super.key,
    required this.name,
    required this.specialty,
    required this.rating,
    this.imageUrl,
    this.imageAssetPath,
    this.onTap,
    this.onBookNowTap,
  });

  final String name;
  final String specialty;
  final String rating;
  final String? imageUrl;
  final String? imageAssetPath;
  final VoidCallback? onTap;
  final VoidCallback? onBookNowTap;

  static const Color _skyBlue = Color(0xFF4A9EC7);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18.r),
        child: Container(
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
                child: SizedBox(
                  width: 94.w,
                  height: 112.h,
                  child: imageAssetPath != null
                      ? Image.asset(
                          imageAssetPath!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => _imageFallback(),
                        )
                      : (imageUrl != null && imageUrl!.isNotEmpty)
                      ? CachedNetworkImage(
                          imageUrl: imageUrl!,
                          fit: BoxFit.cover,
                          placeholder: (_, _) => _imageFallback(),
                          errorWidget: (_, _, _) => _imageFallback(),
                        )
                      : _imageFallback(),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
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
                                  specialty,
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
                                    rating,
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
                            onTap: onBookNowTap ?? onTap,
                            child: Container(
                              alignment: Alignment.center,
                              padding: EdgeInsets.symmetric(
                                horizontal: 14.w,
                                vertical: 10.h,
                              ),
                              decoration: BoxDecoration(
                                color: _skyBlue,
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
        ),
      ),
    );
  }

  Widget _imageFallback() {
    return Container(
      color: const Color(0xFFE9EEF2),
      child: Icon(Icons.person, color: const Color(0xFF98A3AF), size: 32.sp),
    );
  }
}
