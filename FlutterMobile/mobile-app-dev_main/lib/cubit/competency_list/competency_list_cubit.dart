import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/competency_list_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'competency_list_state.dart';

class CompetencyListCubit extends Cubit<CompetencyListState> {
  CompetencyListCubit() : super(CompetencyListInitial());

  Future<void> fetchCompetencyListApi(competencyId) async {
    emit(CompetencyListLoading());

    List<CompetencyListItem> response =
        await EWorkFlowThreads().competencyListThreads(competencyId);

    print(
        "CompetencyListCubit::fetchCompetencyListApi -> fetch response : ${response} ${response.runtimeType}");

    emit(CompetencyListLoaded(response));
  }
}
