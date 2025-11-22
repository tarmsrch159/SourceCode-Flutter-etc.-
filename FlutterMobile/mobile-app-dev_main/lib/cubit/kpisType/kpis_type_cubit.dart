import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/kpis_type_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'kpis_type_state.dart';

class KpisTypeCubit extends Cubit<KpisTypeState> {
  KpisTypeCubit() : super(KpisTypeInitial());
  List<KpisTypeModelItem> _kpisType = [];

  List<KpisTypeModelItem> get kpisType => _kpisType;

  Future<void> fetchKpisTypeApi() async {
    emit(KpisTypeLoading());

    List<KpisTypeModelItem> response =
        await EWorkFlowThreads().kpisTypeThreads();

    print(
        "KpisTypeCubit::fetchKpisTypeApi -> fetch response : ${response} ${response.runtimeType}");
    _kpisType = response;
    print("KpisTypeCubit::fetchKpisTypeApi -> _kpisTypee : ${_kpisType} ");
    emit(KpisTypeLoaded(response));
  }
}
