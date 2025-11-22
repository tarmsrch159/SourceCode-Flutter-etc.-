// Fetch time attendance request forms
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/cubit/eform/approver/search_self_task/cubit/search_self_task_cubit.dart';

import '../../cubit/eform/common_location_list/cubit/common_location_list_cubit.dart';
import '../../cubit/eform/get_approver/cubit/get_approver_cubit.dart';
import '../../cubit/eform/time_attendance_forms/get_forms_attendance/cubit/get_forms_time_attendance_cubit.dart';
import '../../cubit/eform/time_attendance_forms/time_attendance_forms_cubit.dart';
import '../../cubit/eform/travel_allowance_forms/cubit/travel_allowance_forms_cubit.dart';
import '../../cubit/eform/travel_allowance_forms/get_forms_travel_allowance/cubit/get_forms_travel_allowance_cubit.dart';
import '../../cubit/notification/cubit/nofication_list_cubit.dart';
import '../../service_locator.dart';

// * Time attendance
// * Get time attendance request
Future<void> fetchTimeAttendanceRequestFormsCubit({
  bool firstLoad = false,
  bool hasFilter = false,
  bool refresh = false,
  statusIds,
  startDate,
  endDate,
}) async {
  BlocProvider.of<TimeAttendanceFormsCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .loadTimeAttendanceEform(
    firstLoad: firstLoad,
    hasFilter: hasFilter,
    refresh: refresh,
    statusIds: startDate,
    endDate: endDate
  );
}

// * Get Time atttendance form
Future<void> fetchGetFormsTimeAttendanceCubit({requestId}) async {
  // * Get form by request id
  await BlocProvider.of<GetFormsTimeAttendanceCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .getFormsTimeAttendanceEform(requestId: requestId);
}

// * Get Timelime approver
Future<void> fetchGetApproverCubit({requestId}) async {
  // * Get approver
  await BlocProvider.of<GetApproverCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .getApproverEform(requestId: requestId);
}

// * Get Notification list
Future<void> fetchNotificationListCubit({
  bool firstLoad = false,
  bool hasFilter = false,
  bool refresh = false,
  requestId,
}) async {
  // * Get Notification list
  await BlocProvider.of<NoficationListCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .loadNotification(firstLoad: firstLoad, refresh: refresh);
}

// * Travel allowance
// * Get travel allowance request
Future<void> fetchTravelAllowanceRequestFormsCubit({
  bool firstLoad = false,
  bool hasFilter = false,
  bool refresh = false,
  statusIds,
  startDate,
  endDate,
}) async {
  BlocProvider.of<TravelAllowanceFormsCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .loadTravelAllowanceEform(
    firstLoad: firstLoad,
    hasFilter: hasFilter,
    refresh: refresh,
    statusIds: statusIds,
    startDate: startDate,
    endDate: endDate,
  );
}

// * Get travel allowance form
Future<void> fetchGetFormsTravelAllowanceCubit({requestId}) async {
  // * Get form by request id
  await BlocProvider.of<GetFormsTravelAllowanceCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .getFormsTravelAllowanceEform(requestId: requestId);
}

// * Get common location list
Future<void> fetchGetCommonLocationListCubit() async {
  // * Get data
  await BlocProvider.of<CommonLocationListCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .getCommonLocationList();
}

// * Serach self task
// * Get task approver
Future<void> fetchSearchSelfTaskCubit({
  bool firstLoad = false,
  bool hasFilter = false,
  bool refresh = false,
  statusIds,
  startDate,
  endDate,
  taskType = 0,
}) async {
  BlocProvider.of<SearchSelfTaskCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .loadSearchSelfTaskLoad(
    firstLoad: firstLoad,
    hasFilter: hasFilter,
    refresh: refresh,
    statusIds: statusIds,
    startDate: startDate,
    endDate: endDate,
    taskType: taskType,
  );
}
