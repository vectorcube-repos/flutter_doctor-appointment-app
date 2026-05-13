part of 'doctors_bloc.dart';

sealed class DoctorsState extends Equatable {
  const DoctorsState();

  @override
  List<Object> get props => [];
}

final class DoctorsInitial extends DoctorsState {
  @override
  List<Object> get props => [];
}

final class DoctorsLoading extends DoctorsState {
  @override
  List<Object> get props => [];
}

final class DoctorsLoaded extends DoctorsState {
  final List<Doctor> doctors;

  const DoctorsLoaded({required this.doctors});

  @override
  List<Object> get props => [doctors];
}

final class DoctorsLoadingFailure extends DoctorsState {
  final String message;

  const DoctorsLoadingFailure({required this.message});

  @override
  List<Object> get props => [message];
}
