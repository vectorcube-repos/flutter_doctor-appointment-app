import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:doctor_appointment_app/core/common/widgets/doctor_card_widget.dart';
import 'package:doctor_appointment_app/features/home/presentation/bloc/home_bloc.dart';
import 'package:doctor_appointment_app/features/home/presentation/widgets/home_header.dart';
import 'package:doctor_appointment_app/features/home/presentation/widgets/section_header.dart';
import 'package:doctor_appointment_app/features/home/presentation/widgets/specialty_card.dart';
import 'package:doctor_appointment_app/features/home/presentation/widgets/upcoming_appointment_banner.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading || state is HomeInitial) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is HomeLoadingFailure) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14.sp),
                  ),
                ),
              );
            }

            final loadedState = state as HomeLoaded;
            final departments = loadedState.data.departments;
            final doctors = loadedState.data.doctors;
            final banner = loadedState.data.banner;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const HomeHeader(),
                  SizedBox(height: 16.h),
                  UpcomingAppointmentBanner(banner: banner),
                  SizedBox(height: 24.h),
                  SectionHeader(
                    title: 'Specialties',
                    onTap: _noop,
                    showAction: false,
                  ),
                  SizedBox(height: 14.h),
                  if (departments.isNotEmpty)
                    SizedBox(
                      height: 154.h,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: departments.length,
                        separatorBuilder: (_, _) => SizedBox(width: 12.w),
                        itemBuilder: (_, index) {
                          return SpecialtyCard(item: departments[index]);
                        },
                      ),
                    ),
                  SizedBox(height: 24.h),
                  SectionHeader(
                    title: 'Popular Doctors',
                    onTap: () => context.goNamed('doctors'),
                  ),
                  SizedBox(height: 12.h),
                  doctors.isEmpty
                      ? Padding(
                          padding: EdgeInsets.symmetric(vertical: 24.h),
                          child: Center(
                            child: Text(
                              'No doctors available',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: const Color(0xFF8A8E95),
                              ),
                            ),
                          ),
                        )
                      : ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: doctors.length,
                          separatorBuilder: (_, _) => SizedBox(height: 12.h),
                          itemBuilder: (_, index) {
                            final doctor = doctors[index];
                            return DoctorCardWidget(
                              name: doctor.name,
                              specialty: doctor.department,
                              rating:
                                  '${doctor.currentReview} (${doctor.totalReviews})',
                              imageUrl: doctor.photo,
                              onBookNowTap: () => context.pushNamed(
                                'doctor-booking',
                                extra: {
                                  'doctorId': doctor.id,
                                  'doctorRating': doctor.currentReview,
                                  'doctorTotalReviews': doctor.totalReviews,
                                },
                              ),
                            );
                          },
                        ),
                  SizedBox(height: 16.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

void _noop() {}
