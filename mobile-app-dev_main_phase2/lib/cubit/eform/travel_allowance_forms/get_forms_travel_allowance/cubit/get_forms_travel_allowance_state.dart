part of 'get_forms_travel_allowance_cubit.dart';

@immutable
sealed class GetFormsTravelAllowanceState {}

final class GetFormsTravelAllowanceInitial
    extends GetFormsTravelAllowanceState {}

// ignore: must_be_immutable
class GetTravelAllowanceFormLoadedData extends GetFormsTravelAllowanceState {
  GetFormsTravelAllowanceModel items;
  GetTravelAllowanceFormLoadedData(this.items);

  @override
  List<Object> get props => [items];
}

class GetTravelAllowanceFormsLoading extends GetFormsTravelAllowanceState {}

class GetTravelAllowanceFormsError extends GetFormsTravelAllowanceState {}
