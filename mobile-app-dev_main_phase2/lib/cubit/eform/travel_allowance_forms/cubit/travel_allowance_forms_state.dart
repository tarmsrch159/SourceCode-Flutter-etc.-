part of 'travel_allowance_forms_cubit.dart';

@immutable
sealed class TravelAllowanceFormsState {}

final class TravelAllowanceFormsInitial extends TravelAllowanceFormsState {}

// ignore: must_be_immutable
class TravelAllowanceFormsLoadedData extends TravelAllowanceFormsState {
  List<TravelAllowanceItem> contents;
  TravelAllowanceFormsLoadedData(this.contents);

  @override
  List<Object> get props => [contents];
}

class TravelAllowanceFormsLoading extends TravelAllowanceFormsState {}

class TravelAllowanceFormsError extends TravelAllowanceFormsState {}
