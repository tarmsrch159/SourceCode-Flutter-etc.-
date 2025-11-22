part of 'pms_cubit.dart';

@immutable
sealed class PmsState {}

final class PmsInitial extends PmsState {}

class PmsLoaded extends PmsState {
  final List<PmsModelItem> items;
  PmsLoaded(this.items);

  @override
  List<Object> get props => [items];
}

class PmsLoading extends PmsState {}
