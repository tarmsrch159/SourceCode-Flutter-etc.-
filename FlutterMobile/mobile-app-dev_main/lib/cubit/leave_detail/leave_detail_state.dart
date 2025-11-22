part of 'leave_detail_cubit.dart';

@immutable
sealed class LeaveDetailState {}

final class LeaveDetailInitial extends LeaveDetailState {}

class LeaveDetailLoaded extends LeaveDetailState {
  final LeaveDetailModel? item;
  LeaveDetailLoaded(this.item);

  @override
  List<Object> get props => [item!];
}

class LeaveDetailLoading extends LeaveDetailState {}
