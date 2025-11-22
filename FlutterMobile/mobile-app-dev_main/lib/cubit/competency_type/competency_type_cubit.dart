import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/competency_type_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'competency_type_state.dart';

class CompetencyTypeCubit extends Cubit<CompetencyTypeState> {
  CompetencyTypeCubit() : super(CompetencyTypeInitial());

  CompetencyTypeModel? _competencyType;

  CompetencyTypeModel? get competencyType => _competencyType;

  Future<void> fetchCompetencyApi() async {
    emit(CompetencyTypeLoading());

    CompetencyTypeModel response =
        await EWorkFlowThreads().competencyTypeThreads();

    print(
        "CompetencyTypeCubit::fetchCompetencyApi -> fetch response : ${response} ${response.runtimeType}");
    _competencyType = response;
    print(
        "CompetencyTypeCubit::fetchCompetencyApi -> _competencyType : ${_competencyType} ");

    emit(CompetencyTypeLoaded(response));
  }
}
