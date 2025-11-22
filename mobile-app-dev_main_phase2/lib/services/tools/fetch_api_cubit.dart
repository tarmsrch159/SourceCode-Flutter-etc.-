import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/cubit/competency_type/competency_type_cubit.dart';
import 'package:hi_tech_app/cubit/kpis_list/kpis_list_cubit.dart';
import 'package:hi_tech_app/cubit/leave_detail/leave_detail_cubit.dart';
import 'package:hi_tech_app/cubit/leave_history/leave_history_cubit.dart';
import 'package:hi_tech_app/cubit/leave_history_month_list/leave_history_month_list_cubit.dart';
import 'package:hi_tech_app/cubit/leave_timeline/leave_timeline_cubit.dart';

import '../../cubit/attendance_history/attendance_history_cubit.dart';
import '../../cubit/attendance_summary/attendance_summary_cubit.dart';
import '../../cubit/competency_list/competency_list_cubit.dart';
import '../../cubit/kpisType/kpis_type_cubit.dart';
import '../../cubit/leave/leave_cubit.dart';
import '../../cubit/leave_permission/leave_permission_cubit.dart';
import '../../cubit/leave_shift/leave_shift_cubit.dart';
import '../../cubit/leave_type/leave_type_cubit.dart';
import '../../cubit/nine_box/nine_box_cubit.dart';
import '../../cubit/nine_box_id/nine_box_id_cubit.dart';
import '../../cubit/otp/otp_cubit.dart';
import '../../cubit/pms/pms_cubit.dart';
import '../../cubit/task_id/task_id_cubit.dart';
import '../../service_locator.dart';

void fetchAttendanceSummaryApiCubit(
    {required selectedMonth, required selectedYear}) {
  // Fetch api attendance summary
  BlocProvider.of<AttendanceSummaryCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchAttendanceSummaryApi(selectedMonth, selectedYear);
}

void fetchPmsApiCubit({required startYear, required endYear}) {
  // Fetch api attendance summary
  BlocProvider.of<PmsCubit>(NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchPmsApi(startYear, endYear);
}

// Fetch 9Box
void fetchNineBoxApiCubit() {
  BlocProvider.of<NineBoxCubit>(NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchNineBoxApi();
}

// Fetch 9Box ID
Future<void> fetchNineBoxIdApiCubit(boxId) async {
  // Fetch api attendance summary
  await BlocProvider.of<NineBoxIdCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchNineBoxIdApi(boxId);
}

// Fetch Attendance Hisory
void fetchAttendanceHistoryApiCubit(startData, endDate) {
  // Fetch api attendance history
  BlocProvider.of<AttendanceHistoryCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchAttendanceHistoryApi(startData, endDate);
}

// ! Not in use.
void fetchLeaveApiCubit(params) {
  // Fetch api attendance history
  BlocProvider.of<LeaveCubit>(NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchLeaveApi(params);
}

// Fetch leave history
// แสดงกราฟ
void fetchLeaveHistoryApiCubit(params) {
  // Fetch api attendance history
  BlocProvider.of<LeaveHistoryCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchLeaveHistoryApi(params);
}

// Fetch KPIs list
fetchKPIsListApiCubit(kpisId) async {
  // Fetch api attendance history
  BlocProvider.of<KpisListCubit>(NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchKPIsListApi(kpisId);
}

// Fetch KPIs Type
Future<void> fetchKPIsTypeApiCubit() async {
  // Fetch api attendance summary
  await BlocProvider.of<KpisTypeCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchKpisTypeApi();
}

// Fetch Competency Tpye
Future<void> fetchCompetenTypeApiCubit() async {
  // Fetch api attendance summary
  await BlocProvider.of<CompetencyTypeCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchCompetencyApi();
}

// Fetch Competency Tpye
Future<void> fetchCompetencyListApiCubit(competencyId) async {
  // Fetch api competencys
  await BlocProvider.of<CompetencyListCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchCompetencyListApi(competencyId);
}

// Fetch leave history detail list
// แสดงข้อมูลจากในกราฟ
Future<void> fetchLeaveHistoryMonthListApiCubit(month, leaveTypeIds) async {
  // Fetch api competencys
  await BlocProvider.of<LeaveHistoryMonthListCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchLeaveHistoryMonthListApi(month, leaveTypeIds);
}

// Fetch leave type
Future<void> fetchLeaveTypeApiCubit() async {
  // Fetch api leave tpye.
  await BlocProvider.of<LeaveTypeCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchLeaveTypeApi();
}

// Fetch laeve shift
Future<void> fetchLeaveShiftApiCubit({startDate, endDate}) async {
  // Fetch api leave tpye.
  await BlocProvider.of<LeaveShiftCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchLeaveShiftApi(startDate: startDate, endDate: endDate);
}

// Fetch leave permission
Future<void> fetchLeavePermissionApiCubit(params) async {
  await BlocProvider.of<LeavePermissionCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchLeavePermissionApi(params);
}

// Fetch task id
Future<void> fetchTaskIdApiCubit(params) async {
  BlocProvider.of<TaskIdCubit>(NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchTaskIdApi(params);
}

// Fetch leave detail
Future<void> fetchLeaveDetailApiCubit(params) async {
  BlocProvider.of<LeaveDetailCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchLeaveDetailApi(params);
}

// Fetch leave timeline
Future<void> fetchLeaveTimelineApiCubit(params) async {
  BlocProvider.of<LeaveTimelineCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchLeaveTimelineApi(params);
}

// Fetch otp
void fetchOtpApiCubit() {
  printLoggerDev("fetchOtpApiCubit ");
  // Fetch api attendance history
  BlocProvider.of<OtpCubit>(NavigationService.navigatorKey.currentContext!,
          listen: false)
      .fetchOtp();
}
