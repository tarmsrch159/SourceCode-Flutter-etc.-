import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/leave_history_month_list_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'leave_history_month_list_state.dart';

class LeaveHistoryMonthListCubit extends Cubit<LeaveHistoryMonthListState> {
  LeaveHistoryMonthListCubit() : super(LeaveHistoryMonthListInitial());

  Future<void> fetchLeaveHistoryMonthListApi(month, leaveTypeIds) async {
    emit(LeaveHistoryMonthListLoading());

    List<LeaveHistoryMonthItem> response =
        await EWorkFlowThreads().historyMonthListThreads(month, leaveTypeIds);

    print(
        "CompetencyListCubit::fetchLeaveHistoryMonthListApi -> fetch response : ${response} ${response.runtimeType}");

    emit(LeaveHistoryMonthListLoaded(response));
  }
}
