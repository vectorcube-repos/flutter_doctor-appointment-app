part of 'doctors_bloc.dart';

sealed class DoctorsEvent extends Equatable {
  const DoctorsEvent();

  @override
  List<Object?> get props => [];
}

final class GetDoctorsEvent extends DoctorsEvent {
  const GetDoctorsEvent();

  @override
  List<Object?> get props => [];
}
