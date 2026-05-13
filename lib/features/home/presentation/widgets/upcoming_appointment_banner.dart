import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:doctor_appointment_app/features/home/domain/entities/home_banner.dart';

class UpcomingAppointmentBanner extends StatelessWidget {
  const UpcomingAppointmentBanner({super.key, this.banner});

  final HomeBanner? banner;

  @override
  Widget build(BuildContext context) {
    final hasBanner = banner != null &&
        (banner!.title.isNotEmpty || banner!.subTitle.isNotEmpty);
    final title = hasBanner ? banner!.title : 'Your Health, Our Priority';
    final subtitle =
        hasBanner ? banner!.subTitle : 'Find trusted doctors and book care quickly.';

    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: SizedBox(
        width: double.infinity,
        height: 148.h,
        child: Stack(
          fit: StackFit.expand,
          children: [
            _buildBackground(),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF17455D).withValues(alpha: 0.8),
                    const Color(0xFF17455D).withValues(alpha: 0.1),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(14.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      height: 1.15,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.95),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackground() {
    if (banner != null && banner!.imageUrl.trim().isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: banner!.imageUrl,
        fit: BoxFit.cover,
        placeholder: (_, _) => _placeholderBackground(),
        errorWidget: (_, _, _) => _placeholderBackground(),
      );
    }
    return _placeholderBackground();
  }

  Widget _placeholderBackground() {
    return Image.asset(
      'assets/images/home_banner.png',
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Container(color: const Color.fromARGB(255, 197, 199, 200)),
    );
  }
}
