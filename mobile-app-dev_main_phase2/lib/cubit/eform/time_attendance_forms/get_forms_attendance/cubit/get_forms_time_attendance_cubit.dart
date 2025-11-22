import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../models/form/time_attendance/get_forms_time_attendance_model.dart';
import '../../../../../threads/eform/eform_threads.dart';

part 'get_forms_time_attendance_state.dart';

class GetFormsTimeAttendanceCubit extends Cubit<GetFormsTimeAttendanceState> {
  GetFormsTimeAttendanceCubit() : super(GetFormsTimeAttendanceInitial());

  /// * Form item detail
  GetFormsTimeAttendanceModel _formItemsDetail = GetFormsTimeAttendanceModel();
  GetFormsTimeAttendanceModel get formItemsDetail => _formItemsDetail;

  // * Load get forms time attendance request eform
  Future<void> getFormsTimeAttendanceEform({required int requestId}) async {
    // * Loading form
    emit(GetFormsTimeAttendanceLoading());
    // emit(GetFormsTimeAttendanceError());

    var params = {"requestId": requestId};
    // * Fetch APIs.
    GetFormsTimeAttendanceModel response = await EFormThreads()
        .getFormsTimeAttendanceRequestThreads(params: params);

    _formItemsDetail = response;

    emit(GetFormsTimeAttendanceLoadData(response));
  }
}
