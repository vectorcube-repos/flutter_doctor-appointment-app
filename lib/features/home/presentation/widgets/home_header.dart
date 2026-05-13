import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:doctor_appointment_app/features/authentication/presentation/bloc/auth/auth_bloc.dart';
import 'package:doctor_appointment_app/features/authentication/presentation/bloc/auth/auth_state.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (prev, curr) => prev.user != curr.user,
      builder: (context, authState) {
        final user = authState.user;
        final displayName = user != null && user.name.trim().isNotEmpty
            ? user.name.trim()
            : 'Guest';
        final greeting = user != null ? 'Welcome Back' : 'Welcome';

        return Row(
          children: [
            Container(
              width: 46.w,
              height: 46.w,
              decoration: BoxDecoration(
                color: const Color(0xFFFFD5B3),
                borderRadius: BorderRadius.circular(23.r),
              ),
              child: Icon(
                Icons.person,
                color: Colors.brown.shade700,
                size: 26.sp,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    greeting,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: const Color(0xFF7E8188),
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    displayName,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1E2126),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class RoundIconButton extends StatelessWidget {
  const RoundIconButton({required this.icon, required this.onTap, super.key});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFE2E5EA)),
        ),
        child: Icon(icon, size: 22.sp, color: const Color(0xFF2D3035)),
      ),
    );
  }
}
