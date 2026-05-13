import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:doctor_appointment_app/core/common/widgets/doctor_card_widget.dart';
import 'package:doctor_appointment_app/core/theme/app_colors.dart';
import 'package:doctor_appointment_app/core/theme/theme_extensions.dart';
import 'package:doctor_appointment_app/features/doctors/presentation/bloc/doctors_bloc.dart';
import 'package:go_router/go_router.dart';

class DoctorsScreen extends StatelessWidget {
  const DoctorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: BlocBuilder<DoctorsBloc, DoctorsState>(
        builder: (context, state) {
          if (state is DoctorsLoadingFailure) {
            return CustomScrollView(
              slivers: [
                _buildSliverAppBar(context),
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: context.typography.body,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }

          final loadedState = state is DoctorsLoaded ? state : null;
          return CustomScrollView(
            slivers: [
              _buildSliverAppBar(context),
              if (loadedState == null)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 24.h),
                      child: const CircularProgressIndicator(),
                    ),
                  ),
                )
              else if (loadedState.doctors.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Text(
                        'No doctors available right now.',
                        textAlign: TextAlign.center,
                        style: context.typography.body,
                      ),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 0),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final doctor = loadedState.doctors[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: DoctorCardWidget(
                          name: doctor.name,
                          specialty:
                              (doctor.department?.trim().isNotEmpty ?? false)
                                  ? doctor.department!
                                  : 'null',
                          rating: _formatRating(doctor),
                          imageUrl: doctor.photo,
                          onBookNowTap: () {
                            context.pushNamed(
                              'doctor-booking',
                              extra: {
                                'doctorId': doctor.id,
                                'doctorRating': doctor.currentReview,
                                'doctorTotalReviews': doctor.totalReviews,
                              },
                            );
                          },
                          onTap: () {
                            context.pushNamed(
                              'doctor-booking',
                              extra: {
                                'doctorId': doctor.id,
                                'doctorRating': doctor.currentReview,
                                'doctorTotalReviews': doctor.totalReviews,
                              },
                            );
                          },
                        ),
                      );
                    }, childCount: loadedState.doctors.length),
                  ),
                ),
              SliverToBoxAdapter(child: SizedBox(height: 16.h)),
            ],
          );
        },
      ),
    );
  }

  String _formatRating(dynamic doctor) {
    final review = doctor.currentReview;
    final total = doctor.totalReviews;
    if (review != null && total != null) {
      return '${review.toStringAsFixed(1)} ($total)';
    }
    if (review != null) return review.toStringAsFixed(1);
    return 'null';
  }

  SliverAppBar _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      floating: true,
      snap: true,
      pinned: false,
      centerTitle: true,
      backgroundColor: AppColors.lightBackground,
      surfaceTintColor: AppColors.lightBackground,
      elevation: 0,
      scrolledUnderElevation: 0,
      title: Text('Doctors', style: context.typography.pageTitle),
    );
  }
}
