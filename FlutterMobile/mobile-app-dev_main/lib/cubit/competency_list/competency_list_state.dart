part of 'competency_list_cubit.dart';

@immutable
sealed class CompetencyListState {}

final class CompetencyListInitial extends CompetencyListState {}

class CompetencyListLoaded extends CompetencyListState {
  final List<CompetencyListItem> items;
  CompetencyListLoaded(this.items);

  @override
  List<Object> get props => [items];
}

class CompetencyListLoading extends CompetencyListState {}
