import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AppointmentConfirmationScreen extends StatelessWidget {
  const AppointmentConfirmationScreen({
    super.key,
    required this.dateLabel,
    required this.timeLabel,
    required this.doctorName,
  });

  final String dateLabel;
  final String timeLabel;
  final String doctorName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FB),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -70.h,
              right: -50.w,
              child: Container(
                width: 220.w,
                height: 220.w,
                decoration: BoxDecoration(
                  color: const Color(0xFF4A9EC7).withValues(alpha: 0.07),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              top: -40.h,
              left: -40.w,
              child: Container(
                width: 160.w,
                height: 160.w,
                decoration: BoxDecoration(
                  color: const Color(0xFF2F9E59).withValues(alpha: 0.05),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 24.h),
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.fromLTRB(20.w, 22.h, 20.w, 18.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22.r),
                          border: Border.all(color: const Color(0xFFE7EDF2)),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFF102A3A,
                              ).withValues(alpha: 0.06),
                              blurRadius: 18,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 88.w,
                              height: 88.w,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF5AAFD7),
                                    Color(0xFF4A9EC7),
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFF4A9EC7,
                                    ).withValues(alpha: 0.26),
                                    blurRadius: 16,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.check_rounded,
                                color: Colors.white,
                                size: 52.sp,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              'Appointment Confirmed',
                              style: TextStyle(
                                fontSize: 23.sp,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF1E2126),
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'Your booking is complete. Please arrive 10 minutes early.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: const Color(0xFF64707F),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 18.h),
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(12.w),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3F8FB),
                                borderRadius: BorderRadius.circular(14.r),
                                border: Border.all(
                                  color: const Color(0xFFE5EDF3),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _InfoRow(label: 'Doctor', value: doctorName),
                                  SizedBox(height: 10.h),
                                  _InfoRow(label: 'Date', value: dateLabel),
                                  SizedBox(height: 10.h),
                                  _InfoRow(label: 'Time', value: timeLabel),
                                  SizedBox(height: 10.h),
                                  const _InfoRow(
                                    label: 'Payment',
                                    value: 'Pay at hospital',
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 52.h,
                    child: ElevatedButton(
                      onPressed: () => context.goNamed('appointments'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4A9EC7),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                      ),
                      child: Text(
                        'Go to My Appointments',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  SizedBox(
                    width: double.infinity,
                    height: 48.h,
                    child: OutlinedButton(
                      onPressed: () => context.goNamed('home'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF4A9EC7),
                        side: const BorderSide(color: Color(0xFF4A9EC7)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                      ),
                      child: Text(
                        'Back to Home',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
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
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 74.w,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF6B7280),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 12.5.sp,
              color: const Color(0xFF1F232A),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
