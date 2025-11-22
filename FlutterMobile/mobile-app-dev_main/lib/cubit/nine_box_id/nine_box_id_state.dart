part of 'nine_box_id_cubit.dart';

@immutable
sealed class NineBoxIdState {}

final class NineBoxIdInitial extends NineBoxIdState {}

class NineBoxIdLoaded extends NineBoxIdState {
  final NineBoxIdModel items;
  NineBoxIdLoaded(this.items);

  @override
  List<Object> get props => [items];
}

class NineBoxIdLoading extends NineBoxIdState {}
