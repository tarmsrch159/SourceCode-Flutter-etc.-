part of 'nine_box_cubit.dart';

@immutable
sealed class NineBoxState {}

final class NineBoxInitial extends NineBoxState {}

class NineBoxLoaded extends NineBoxState {
  final List<NineBoxModelItem> items;
  NineBoxLoaded(this.items);

  @override
  List<Object> get props => [items];
}

class NineBoxLoading extends NineBoxState {}
