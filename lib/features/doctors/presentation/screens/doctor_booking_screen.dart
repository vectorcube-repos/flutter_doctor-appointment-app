import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:doctor_appointment_app/features/doctors/domain/entities/doctor_slot.dart';
import 'package:doctor_appointment_app/features/doctors/presentation/bloc/doctor_booking_bloc.dart';
import 'package:go_router/go_router.dart';

class DoctorBookingScreen extends StatelessWidget {
  const DoctorBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAFC),
      body: SafeArea(
        child: BlocConsumer<DoctorBookingBloc, DoctorBookingState>(
          listenWhen: (previous, current) =>
              previous.message != current.message ||
              previous.bookingCompleted != current.bookingCompleted,
          listener: (context, state) {
            if (state.message != null && state.message!.isNotEmpty) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message!)));
              context.read<DoctorBookingBloc>().add(
                const DoctorBookingMessageCleared(),
              );
            }

            if (state.bookingCompleted && state.selectedSlot != null) {
              final selectedSlot = state.selectedSlot!;
              context.read<DoctorBookingBloc>().add(
                const DoctorBookingSubmissionHandled(),
              );
              context.pushNamed(
                'appointment-confirmation',
                extra: {
                  'dateLabel': _formatDateLabel(state.selectedDate),
                  'timeLabel': _formatRangeLabel(
                    selectedSlot.startTime,
                    selectedSlot.endTime,
                  ),
                  'doctorName': state.availability?.doctorName ?? 'null',
                },
              );
            }
          },
          builder: (context, state) {
            final slots = state.slots;

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _TopBar(
                          onBackTap: () => Navigator.of(context).maybePop(),
                        ),
                        SizedBox(height: 14.h),
                        _DoctorCard(
                          name: state.availability?.doctorName ?? 'null',
                          speciality:
                              state.availability?.doctorSpeciality ?? 'null',
                          rating: state.effectiveRating,
                          totalReviews: state.effectiveTotalReviews,
                          photoUrl: state.availability?.doctorPhoto ?? '',
                          isActive: state.availability?.isDoctorActive ?? true,
                        ),
                        SizedBox(height: 20.h),
                        const _SectionTitle(title: 'Select Date'),
                        SizedBox(height: 12.h),
                        SizedBox(
                          height: 86.h,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: state.dateOptions.length,
                            separatorBuilder: (_, _) => SizedBox(width: 10.w),
                            itemBuilder: (_, index) {
                              final date = state.dateOptions[index];
                              final isSelected = _isSameDate(
                                state.selectedDate,
                                date,
                              );
                              return _DayChip(
                                date: date,
                                isSelected: isSelected,
                                onTap: () => context
                                    .read<DoctorBookingBloc>()
                                    .add(DoctorBookingDateChanged(date)),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 20.h),
                        _SectionTitle(
                          title: 'Available Time Slots',
                          subtitle: 'Consultation duration: 30 mins',
                        ),
                        SizedBox(height: 12.h),
                        if (state.isLoadingSlots && slots.isEmpty)
                          const Center(child: CircularProgressIndicator())
                        else if (slots.isEmpty)
                          Text(
                            'No slots available for selected date.',
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xFF7A8291),
                              fontWeight: FontWeight.w500,
                            ),
                          )
                        else
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              mainAxisSpacing: 10.h,
                              crossAxisSpacing: 10.w,
                              childAspectRatio: 2.0,
                            ),
                            itemCount: slots.length,
                            itemBuilder: (context, index) {
                              final slot = slots[index];
                              final slotKey =
                                  '${slot.startTime}_${slot.endTime}';
                              final isSelected =
                                  state.selectedSlotKey == slotKey;
                              return _TimeChip(
                                slot: slot,
                                isSelected: isSelected,
                                onTap: slot.available
                                    ? () => context
                                        .read<DoctorBookingBloc>()
                                        .add(
                                          DoctorBookingSlotSelected(slotKey),
                                        )
                                    : null,
                              );
                            },
                          ),
                        SizedBox(height: 20.h),
                        _ConsultationSummary(
                          dateLabel: _formatDateLabel(state.selectedDate),
                          timeLabel: state.selectedSlot == null
                              ? 'null'
                              : _formatRangeLabel(
                                  state.selectedSlot!.startTime,
                                  state.selectedSlot!.endTime,
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
                _BottomBar(
                  isBusy: state.isBooking,
                  onConfirm: slots.isEmpty || state.isBooking
                      ? null
                      : () {
                          context.read<DoctorBookingBloc>().add(
                            const DoctorBookingSubmitted(),
                          );
                        },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  static bool _isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  static String _formatDateLabel(DateTime date) {
    const weekDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    final weekday = weekDays[date.weekday - 1];
    final month = months[date.month - 1];
    return '$weekday, ${date.day} $month';
  }

  static String _formatRangeLabel(String startTime, String endTime) {
    return '${_formatTimeLabel(startTime)} - ${_formatTimeLabel(endTime)}';
  }

  static String _formatTimeLabel(String value) {
    final parts = value.split(':');
    if (parts.length < 2) return value;

    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return value;

    final normalizedHour = hour % 24;
    final isPm = normalizedHour >= 12;
    final displayHour = normalizedHour == 0
        ? 12
        : normalizedHour > 12
        ? normalizedHour - 12
        : normalizedHour;
    final displayMinute = minute.toString().padLeft(2, '0');
    final suffix = isPm ? 'PM' : 'AM';

    return '${displayHour.toString().padLeft(2, '0')}:$displayMinute $suffix';
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.onBackTap});

  final VoidCallback onBackTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _CircleIconButton(
          icon: Icons.arrow_back_ios_new_rounded,
          onTap: onBackTap,
        ),
        Expanded(
          child: Text(
            'Book Appointment',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF191C22),
            ),
          ),
        ),
        SizedBox(width: 42.w, height: 42.w),
      ],
    );
  }
}

class _DoctorCard extends StatelessWidget {
  final String name;
  final String speciality;
  final double? rating;
  final int? totalReviews;
  final String photoUrl;
  final bool isActive;

  const _DoctorCard({
    required this.name,
    required this.speciality,
    this.rating,
    this.totalReviews,
    required this.photoUrl,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: const Color(0xFFE9EEF4)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4A9EC7).withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14.r),
            child: Container(
              width: 112.w,
              height: 128.h,
              color: const Color(0xFFEAF2F7),
              child: photoUrl.trim().isEmpty
                  ? _fallbackIcon()
                  : CachedNetworkImage(
                      imageUrl: photoUrl,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => _fallbackIcon(),
                      errorWidget: (_, _, _) => _fallbackIcon(),
                    ),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 19.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1A1E25),
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  speciality,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF5D6572),
                  ),
                ),
                SizedBox(height: 6.h),
                Row(
                  children: [
                    _Tag(
                      icon: isActive
                          ? Icons.verified_rounded
                          : Icons.cancel_outlined,
                      label: isActive ? 'Active' : 'Inactive',
                    ),
                    if (rating != null || totalReviews != null) ...[
                      SizedBox(width: 8.w),
                      Icon(
                        Icons.star_rounded,
                        size: 14.sp,
                        color: const Color(0xFFF8BF2A),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        rating != null
                            ? '${rating!.toStringAsFixed(1)}${totalReviews != null ? ' ($totalReviews)' : ''}'
                            : '($totalReviews)',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF3A3D43),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _fallbackIcon() {
    return Icon(Icons.person, size: 46.sp, color: const Color(0xFF758199));
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 17.sp,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1F232A),
          ),
        ),
        if (subtitle != null) ...[
          SizedBox(height: 2.h),
          Text(
            subtitle!,
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF707784),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}

class _ConsultationSummary extends StatelessWidget {
  const _ConsultationSummary({
    required this.dateLabel,
    required this.timeLabel,
  });

  final String dateLabel;
  final String timeLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFE8EDF3)),
      ),
      child: Column(
        children: [
          _SummaryRow(label: 'Appointment', value: '$dateLabel • $timeLabel'),
          SizedBox(height: 10.h),
          const _SummaryRow(
            label: 'Consultation Type',
            value: 'In-clinic Visit',
          ),
          SizedBox(height: 10.h),
          const _SummaryRow(label: 'Payment', value: 'Pay at hospital'),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13.sp,
              color: const Color(0xFF6B7280),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13.sp,
            color: const Color(0xFF1F232A),
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.onConfirm, required this.isBusy});

  final VoidCallback? onConfirm;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: const Color(0xFFE8EDF3), width: 1.w),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 52.h,
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF4A9EC7),
                    side: const BorderSide(color: Color(0xFF4A9EC7)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              flex: 2,
              child: SizedBox(
                height: 52.h,
                child: ElevatedButton(
                  onPressed: onConfirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4A9EC7),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  child: isBusy
                      ? SizedBox(
                          width: 18.w,
                          height: 18.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          'Confirm Appointment',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                          ),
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

class _Tag extends StatelessWidget {
  const _Tag({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF4F8),
        borderRadius: BorderRadius.circular(99.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12.sp, color: const Color(0xFF4A9EC7)),
          SizedBox(width: 4.w),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              color: const Color(0xFF326F8D),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _DayChip extends StatelessWidget {
  const _DayChip({
    required this.date,
    required this.isSelected,
    required this.onTap,
  });

  final DateTime date;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const weekDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final weekDay = weekDays[date.weekday - 1];

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 66.w,
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4A9EC7) : Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF4A9EC7)
                : const Color(0xFFE4E9F1),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              date.day.toString(),
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : const Color(0xFF1E2228),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              weekDay,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : const Color(0xFF7A8291),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimeChip extends StatelessWidget {
  const _TimeChip({
    required this.slot,
    required this.isSelected,
    required this.onTap,
  });

  final DoctorSlot slot;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isBooked = !slot.available;
    final backgroundColor = isSelected
        ? const Color(0xFF4A9EC7)
        : isBooked
        ? const Color(0xFFF4F6F9)
        : Colors.white;
    final borderColor = isSelected
        ? const Color(0xFF4A9EC7)
        : isBooked
        ? const Color(0xFFE3E8EF)
        : const Color(0xFFE1E6EE);
    final timeColor = isSelected
        ? Colors.white
        : isBooked
        ? const Color(0xFF9AA3B2)
        : const Color(0xFF343B47);
    final statusColor = isSelected
        ? Colors.white.withValues(alpha: 0.95)
        : isBooked
        ? const Color(0xFFB2BBC9)
        : const Color(0xFF35A968);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(vertical: 5.h),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              DoctorBookingScreen._formatTimeLabel(slot.startTime),
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
                color: timeColor,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              isBooked ? 'Booked' : 'Available',
              style: TextStyle(
                fontSize: isBooked ? 9.sp : 11.sp,
                fontWeight: FontWeight.w600,
                color: statusColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42.w,
        height: 42.w,
        decoration: const BoxDecoration(
          color: Color(0xFFF1F4F8),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 19.sp, color: const Color(0xFF1F232A)),
      ),
    );
  }
}
