import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/nine_box_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'nine_box_state.dart';

class NineBoxCubit extends Cubit<NineBoxState> {
  NineBoxCubit() : super(NineBoxInitial());

  List<NineBoxModelItem> _nineBox = [];

  List<NineBoxModelItem> get nineBox => _nineBox;

  Future<void> fetchNineBoxApi() async {
    emit(NineBoxLoading());

    List<NineBoxModelItem>? response =
        await EWorkFlowThreads().nineBoxThreads();

    print(
        "NineBoxCubit::fetchNineBoxApi > EWorkFlowThreads::nineBoxThreads > response : ${response} ${response.runtimeType}");

    _nineBox = response!;
    emit(NineBoxLoaded(response));
  }
}
