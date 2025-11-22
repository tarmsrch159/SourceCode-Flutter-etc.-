import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/nine_box_id_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'nine_box_id_state.dart';

class NineBoxIdCubit extends Cubit<NineBoxIdState> {
  NineBoxIdCubit() : super(NineBoxIdInitial());

  Future<void> fetchNineBoxIdApi(boxId) async {
    emit(NineBoxIdLoading());

    NineBoxIdModel response = await EWorkFlowThreads().nineBoxIdThreads(boxId);

    print(
        "NineBoxIdCubit::fetchNineBoxIdApi > EWorkFlowThreads::nineBoxIdThreads > response : ${response.toJson()} ${response.runtimeType}");

    emit(NineBoxIdLoaded(response));
  }
}
