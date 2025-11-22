import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../common/helper/general_helper.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'task_home_state.dart';

class TaskHomeCubit extends Cubit<TaskHomeState> {
  TaskHomeCubit() : super(TaskHomeInitial());

  Future<void> fetchTaskApi() async {
    emit(TaskHomeLoading());
    try {
      var response = await EWorkFlowThreads().taskListThreads();
      print("fetchTaskApi > response : ${response}");

      emit(TaskHomeLoaded(response));
    } catch (ex) {
      print('catch ex : $ex');
      emit(TaskHomeError());
    } finally {
      print('finally block executed');
    }
  }
}
