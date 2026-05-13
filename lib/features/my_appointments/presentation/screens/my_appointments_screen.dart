import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:doctor_appointment_app/features/my_appointments/domain/entities/appointment.dart';
import 'package:doctor_appointment_app/features/my_appointments/presentation/bloc/appointments_bloc.dart';

class MyAppointmentsScreen extends StatelessWidget {
  const MyAppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      appBar: AppBar(
        centerTitle: true,
        title: const Text('My Appointments'),
        backgroundColor: const Color(0xFFF5F8FF),
        surfaceTintColor: const Color(0xFFF5F8FF),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => context.read<AppointmentsBloc>().add(
                  const AppointmentsRefreshRequested(),
                ),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: BlocBuilder<AppointmentsBloc, AppointmentsState>(
        builder: (context, state) {
          if (state is AppointmentsLoading && state is! AppointmentsLoaded) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is AppointmentsFailure) {
            return Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      size: 48.sp,
                      color: const Color(0xFF72809B),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xFF5D677A),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    TextButton.icon(
                      onPressed: () => context.read<AppointmentsBloc>().add(
                            const AppointmentsFetchRequested(),
                          ),
                      icon: const Icon(Icons.refresh_rounded, size: 20),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }
          if (state is AppointmentsLoaded) {
            final appointments = state.appointments;
            if (appointments.isEmpty) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.event_busy_rounded,
                        size: 64.sp,
                        color: const Color(0xFFE2EAF0),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'No appointments yet',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF5D677A),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Your upcoming and past appointments will appear here.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: const Color(0xFF72809B),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: () async {
                final bloc = context.read<AppointmentsBloc>();
                bloc.add(const AppointmentsRefreshRequested());
                await bloc.stream
                    .where((s) => s is AppointmentsLoaded || s is AppointmentsFailure)
                    .first
                    .timeout(const Duration(seconds: 15));
              },
              child: ListView.separated(
                padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 24.h),
                itemBuilder: (context, index) =>
                    _AppointmentCard(appointment: appointments[index]),
                separatorBuilder: (_, _) => SizedBox(height: 12.h),
                itemCount: appointments.length,
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  const _AppointmentCard({required this.appointment});

  final Appointment appointment;

  @override
  Widget build(BuildContext context) {
    final isCompleted = appointment.isCompleted;

    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: const Color(0xFFE7EDF2)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3D7BEA).withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 88.w,
            height: 104.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              color: const Color(0xFFEAF1FF),
              border: Border.all(color: const Color(0xFFE2EAF0)),
            ),
            clipBehavior: Clip.antiAlias,
            child: _buildPhoto(),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  appointment.doctorName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16.5.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1C222B),
                  ),
                ),
                if (appointment.doctorSpeciality.isNotEmpty) ...[
                  SizedBox(height: 4.h),
                  Text(
                    appointment.doctorSpeciality,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: const Color(0xFF72809B),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
                SizedBox(height: 6.h),
                if (appointment.doctorPhone.isNotEmpty)
                  Row(
                    children: [
                      Icon(
                        Icons.phone_rounded,
                        size: 15.sp,
                        color: const Color(0xFF72809B),
                      ),
                      SizedBox(width: 5.w),
                      Flexible(
                        child: Text(
                          appointment.doctorPhone,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: const Color(0xFF5D677A),
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                SizedBox(height: 9.h),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_month_rounded,
                      size: 15.sp,
                      color: const Color(0xFF72809B),
                    ),
                    SizedBox(width: 5.w),
                    Flexible(
                      child: Text(
                        appointment.date,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: const Color(0xFF5D677A),
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                Row(
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      size: 15.sp,
                      color: const Color(0xFF72809B),
                    ),
                    SizedBox(width: 5.w),
                    Flexible(
                      child: Text(
                        appointment.timeLabel,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: const Color(0xFF5D677A),
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: isCompleted
                  ? const Color(0xFFE9F8EE)
                  : const Color(0xFFFFF4DE),
              borderRadius: BorderRadius.circular(999.r),
            ),
            child: Text(
              _statusLabel(appointment.status),
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                color: isCompleted
                    ? const Color(0xFF2F9E59)
                    : const Color(0xFFB67600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhoto() {
    final photo = appointment.doctorPhoto.trim();
    if (photo.isEmpty) {
      return Center(
        child: Icon(
          Icons.person_rounded,
          color: const Color(0xFF7E8DAA),
          size: 36.sp,
        ),
      );
    }
    return CachedNetworkImage(
      imageUrl: photo,
      fit: BoxFit.cover,
      placeholder: (_, _) => Center(
        child: SizedBox(
          width: 24.w,
          height: 24.h,
          child: const CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
      errorWidget: (_, _, _) => Icon(
        Icons.person_rounded,
        color: const Color(0xFF7E8DAA),
        size: 28.sp,
      ),
    );
  }

  String _statusLabel(String status) {
    final lower = status.trim().toLowerCase();
    if (lower == 'completed') return 'Completed';
    if (lower == 'cancelled' || lower == 'canceled') return 'Cancelled';
    if (lower == 'confirmed') return 'Confirmed';
    return status.isEmpty ? 'Pending' : status;
  }
}
