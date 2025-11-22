part of 'kpis_list_cubit.dart';

@immutable
sealed class KpisListState {}

final class KpisListInitial extends KpisListState {}

class KpisListLoaded extends KpisListState {
  final KpisListModel items;
  KpisListLoaded(this.items);

  @override
  List<Object> get props => [items];
}

class KpisListLoading extends KpisListState {}
