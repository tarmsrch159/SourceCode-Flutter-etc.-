import 'package:bloc/bloc.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:meta/meta.dart';

import '../../../../models/form/get_approver/get_approver_model.dart';
import '../../../../threads/eform/eform_threads.dart';

part 'get_approver_state.dart';

class GetApproverCubit extends Cubit<GetApproverState> {
  GetApproverCubit() : super(GetApproverInitial());

  GetApproverModel _approver = GetApproverModel();
  GetApproverModel get approver => _approver;

  // * Load get forms time attendance request eform
  Future<void> getApproverEform({required int requestId}) async {
    _approver = GetApproverModel();
    // * Loading form
    emit(GetApproverLoading());
    // emit(GetFormsTimeAttendanceError());

    var params = {"requestId": requestId};
    // * Fetch APIs.
    GetApproverModel response =
        await EFormThreads().getApproverThreads(params: params);
    printLoggerDev("GetApproverModel response :${response.items}");

    _approver = response;

    emit(GetApproverLoadData(response));
  }
}
