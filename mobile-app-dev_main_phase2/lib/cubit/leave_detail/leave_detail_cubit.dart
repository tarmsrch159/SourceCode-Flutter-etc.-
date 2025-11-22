import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/leave_detail_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'leave_detail_state.dart';

class LeaveDetailCubit extends Cubit<LeaveDetailState> {
  LeaveDetailCubit() : super(LeaveDetailInitial());

  Future<void> fetchLeaveDetailApi(params) async {
    emit(LeaveDetailLoading());

    LeaveDetailModel? response =
        await EWorkFlowThreads().leaveDetailThreads(params);
    print(
        "LeaveDetailCubit::fetchLeaveHistoryApi > EWorkFlowThreads::leaveHistoryThreads > response : ${response!.toJson()} ${response.runtimeType}");

    emit(LeaveDetailLoaded(response));
  }
}
