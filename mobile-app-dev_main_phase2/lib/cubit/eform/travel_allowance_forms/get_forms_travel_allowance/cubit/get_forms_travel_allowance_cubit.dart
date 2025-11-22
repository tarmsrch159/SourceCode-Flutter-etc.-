import 'package:bloc/bloc.dart';
import 'package:hi_tech_app/models/form/travel_allowance/get_forms_travel_allowance_model.dart';
import 'package:meta/meta.dart';

import '../../../../../models/form/travel_allowance/travel_allowance_model.dart';
import '../../../../../threads/eform/eform_threads.dart';

part 'get_forms_travel_allowance_state.dart';

class GetFormsTravelAllowanceCubit extends Cubit<GetFormsTravelAllowanceState> {
  GetFormsTravelAllowanceCubit() : super(GetFormsTravelAllowanceInitial());

  GetFormsTravelAllowanceModel _formItemsDetail =
      GetFormsTravelAllowanceModel();
  GetFormsTravelAllowanceModel get formItemsDetail => _formItemsDetail;

  // * Load get forms time attendance request eform
  Future<void> getFormsTravelAllowanceEform({required int requestId}) async {
    // * Loading form
    emit(GetTravelAllowanceFormsLoading());

    var params = {"requestId": requestId};
    // * Fetch APIs.
    GetFormsTravelAllowanceModel response = await EFormThreads()
        .getFormsTravelAllowanceRequestThreads(params: params);

    _formItemsDetail = response;

    emit(GetTravelAllowanceFormLoadedData(response));
  }
}
