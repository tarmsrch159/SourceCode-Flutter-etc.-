part of 'competency_type_cubit.dart';

@immutable
sealed class CompetencyTypeState {}

final class CompetencyTypeInitial extends CompetencyTypeState {}

class CompetencyTypeLoaded extends CompetencyTypeState {
  final CompetencyTypeModel items;
  CompetencyTypeLoaded(this.items);

  @override
  List<Object> get props => [items];
}

class CompetencyTypeLoading extends CompetencyTypeState {}
