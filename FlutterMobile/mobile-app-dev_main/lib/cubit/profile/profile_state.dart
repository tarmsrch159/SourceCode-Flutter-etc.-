part of 'profile_cubit.dart';

@immutable
sealed class ProfileState {}

final class ProfileInitial extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final Map<dynamic, dynamic> item;
  ProfileLoaded(this.item);

  @override
  List<Object> get props => [item];
}
