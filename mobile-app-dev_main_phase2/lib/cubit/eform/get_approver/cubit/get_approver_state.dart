part of 'get_approver_cubit.dart';

@immutable
sealed class GetApproverState {}

final class GetApproverInitial extends GetApproverState {}

class GetApproverLoadData extends GetApproverState {
  GetApproverModel items;
  GetApproverLoadData(this.items);

  @override
  List<Object> get props => [items];
}

class GetApproverLoading extends GetApproverState {}

class GetApproverError extends GetApproverState {}
