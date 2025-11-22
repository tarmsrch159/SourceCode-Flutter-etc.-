part of 'common_location_list_cubit.dart';

@immutable
sealed class CommonLocationListState {}

final class CommonLocationListInitial extends CommonLocationListState {}

// ignore: must_be_immutable
class CommonLocationListLoadedData extends CommonLocationListState {
  List<ItemCommonLocation> items;
  CommonLocationListLoadedData(this.items);

  @override
  List<Object> get props => [items];
}

class CommonLocationListLoading extends CommonLocationListState {}

class CommonLocationListError extends CommonLocationListState {}
