abstract class PureEWorkFlowServices {
  /// 1.Fetch auth.
  fetchAuth({required final params});

  /// 2.Fetch refresh token.
  fetchRefreshToken({required final params});

  // 3.Fetch task list id.
  fetchTaskListId({required final params});

  // 4.Fetch profile.
  fetchProfile({required final params});

  // 5.Fetch attendance summary.
  fetchAttendanceSummary({required final params});

  // 6.Fetch PMS.
  fetchPMS({required final params});

  // 7.Fetch KPIs.
  fetchKpis({required final params});

  // 8.Fetch KPIs Type.
  fetchKpisType({required final params});

  // 9.Fetch competency.
  fetchCompetency({required final params});

  // 10.Fetch compentency type.
  fetchCompetencyType({required final params});

  // 11.Fetch 9box.
  fetchNineBoxId({required final params});

  // 12.Fetch leave.
  fetchLeave({required final params});

  // 13.Fetch profile.
  fetchLeaveType({required final params});

  // 14.Fetch leave shift.
  fetchLeaveShift({required final params});

  // 15.Fetch permission.
  fetchLeavePermission({required final params});

  // 16.Fetch download.
  fetchDownloadFileId({required final params});

  // 17.Fetch upload file to multipart/form-data.
  fetchUploadFile({required final params});

  // 18.Fetch submit leave.
  fetchSubmitLeave({required final params});

  // 19.Fetch leave history.
  fetchLeaveHistory({required final params});

  // 20.Fetch leave history detail.
  fetchLeaveHistoryDetail({required final params});

  // 21.Fetch leave detail timeline.
  fetchLeaveDetailTimeline({required final params});

  // 23.Fetch leave detail.
  fetchLeaveDetail({required final params});

  // 24.Fetch attendance history.
  fetchAttendanceHistory({required final params});

  // 25.Fetch Leave detail approve.
  fetchLeaveDetailApprove({required final params});

  // 26.Fetch Leave detail approve.
  fetchLeaveDetailNotApprove({required final params});

  // 27.Fetch task list.
  fetchTaskList({required final params});

  // 28. Fetch nine box.
  fetchNineBox({required final params});

  // 29. Fetch leave submit .
  fetchLeaveSubmitApprove({required final params});

  // * Phase 2
  // * KYC
  // 30. Fetch kyc
  fetchKYC({required final params});

  // 31. Fetch is otp
  fetchIsOtp({required final params});

  // 32. Fetch otp send
  fetchOtpSend({required final params});

  // 33. Fetch otp verify
  fetchOtpVerify({required final params});

  // 34. Fetch kyc profile
  fetchKycProfile({required final params});

  // 35. Fetch is-pin-code
  fetchIsPinCode({required final params});

  // 36. Fetch pin-code first
  fetchPinCodeFirst({required final params});

  // 37. Fetch pin-code verify
  fetchPinCodeVerify({required final params});

  // 38. pin-code
  fetchPinCode({required final params});
}
