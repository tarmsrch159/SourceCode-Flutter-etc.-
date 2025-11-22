part of 'kpis_type_cubit.dart';

@immutable
sealed class KpisTypeState {}

final class KpisTypeInitial extends KpisTypeState {}

class KpisTypeLoaded extends KpisTypeState {
  final List<KpisTypeModelItem> items;
  KpisTypeLoaded(this.items);

  @override
  List<Object> get props => [items];
}

class KpisTypeLoading extends KpisTypeState {}
