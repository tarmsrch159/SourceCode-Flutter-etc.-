import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/kpis_list_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'kpis_list_state.dart';

class KpisListCubit extends Cubit<KpisListState> {
  KpisListCubit() : super(KpisListInitial());

  Future<void> fetchKPIsListApi(kpisId) async {
    emit(KpisListLoading());

    KpisListModel response = await EWorkFlowThreads().kpisListThreads(kpisId);

    // print(
    //     "KpisListCubit::fetchKPIsListApi > EWorkFlowThreads::kpisListThreads > response : ${response.toJson()} ${response.runtimeType}");

    emit(KpisListLoaded(response));
  }
}
