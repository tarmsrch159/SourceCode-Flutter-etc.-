import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/leave_timeline_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'leave_timeline_state.dart';

class LeaveTimelineCubit extends Cubit<LeaveTimelineState> {
  LeaveTimelineCubit() : super(LeaveTimelineInitial());

  Future<void> fetchLeaveTimelineApi(params) async {
    emit(LeaveTimelineLoading());

    LeaveTimelineModel? response =
        await EWorkFlowThreads().leaveTimelineThreads(params);
    print(
        "LeaveTimelineCubit::leaveTimelineThreads > EWorkFlowThreads::LeaveTimelineCubit > response : ${response!.toJson()} ${response.runtimeType}");

    emit(LeaveTimelineLoaded(response));
  }
}
