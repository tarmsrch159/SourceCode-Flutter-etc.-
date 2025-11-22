import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/pms_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'pms_state.dart';

class PmsCubit extends Cubit<PmsState> {
  PmsCubit() : super(PmsInitial());

  Future<void> fetchPmsApi(startYear, endYear) async {
    emit(PmsLoading());

    List<PmsModelItem> response =
        await EWorkFlowThreads().pmsThreads(startYear, endYear);

    print("PmsCubit::fetchPmsApi -> fetch response : ${response}");

    emit(PmsLoaded(response));
  }
}
