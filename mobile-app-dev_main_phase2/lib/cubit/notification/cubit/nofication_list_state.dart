part of 'nofication_list_cubit.dart';

@immutable
sealed class NoficationListState {}

final class NoficationListInitial extends NoficationListState {}

class NotificationLoadedData extends NoficationListState {
  List<ItemsNotification> items;
  int totalRecord;
  int amountDontRead;
  NotificationLoadedData(this.items, this.totalRecord, this.amountDontRead);

  @override
  List<Object> get props => [items];
}

class NotificationLoading extends NoficationListState {}

class NotificationError extends NoficationListState {}
