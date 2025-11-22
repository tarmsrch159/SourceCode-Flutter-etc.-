class EWorkFlowPath {
  //**
  //APIs Name : Authen
  //Method : POST
  //*/
  final String authen = '/mobile/authen';

  //**
  //APIs Name  Refresh Token
  //Method : GET
  //*/
  final String refreshToken = '/mobile/refresh-token';

  //**
  // APIs Name  Task List
  // Endpoint /mobile/task
  // Method  GET
  //*/
  final String taskList = '/mobile/task';

  //**
  // APIs Name Task List
  // Endpoint /mobile/task/{id}
  // Method  POST
  //*/
  final String taskListId = '/mobile/task';

  //**
  // APIs Name  Get my profile
  // Endpoint /mobile/profile
  // Method  GET
  //*/
  final String profile = '/mobile/profile';

  //**
  // APIs Name  Get Attendance Summary
  // Endpoint /mobile/attendance/{month}/{year}
  // Method  GET
  //*/
  final String attendanceSummary = '/mobile/attendance';

  //**
  // APIs Name  Get PMS Result
  // Endpoint /mobile/pms
  // Method  GET
  //*/
  final String pms = '/mobile/pms';

  //**
  // APIs Name  Get Kpis List
  // Endpoint /mobile/kpis-type/{id}/kpis
  // Method  GET
  //*/
  final String kpis = '/mobile/kpis-type';

  //**
  // APIs Name  Get Kpis Type List
  // Endpoint /mobile/kpis-type
  // Method  GET
  //*/
  final String kpisType = '/mobile/kpis-type';

  //**
  // APIs Name  Get Competency List
  // Endpoint /mobile/competency-type/{id}/competency
  // Method  GET
  //*/
  final String competency = '/mobile/competency-type';

  //**
  // APIs Name  Get Competency Type List
  // Endpoint /mobile/competency-type
  // Method  GET
  //*/
  final String competencyType = '/mobile/competency-type';

  //**
  // APIs Name  Get 9Box Detail
  // Endpoint /mobile/9box/{id}
  // Method  GET
  //*/
  final String nineBoxId = '/mobile/9box';

  //**
  // APIs Name  Get 9Box List
  // Endpoint /mobile/9box
  // Method  GET
  //*/
  final String nineBox = '/mobile/9box';

  //**
  // APIs Name  Leave Online History
  // Endpoint /mobile/leave
  // Method  POST
  //*/
  final String leave = '/mobile/leave';

  //**
  // APIs Name  Leave Type
  // Endpoint /mobile/leave-type
  // Method  GET
  //*/
  final String leaveType = '/mobile/leave-type';

  //**
  // APIs Name  Get Timeshift
  // Endpoint /mobile/leave/shift
  // Method  GET
  //*/
  final String leaveShift = '/mobile/leave/shift';

  //**
  // APIs Name  Get Permission
  // Endpoint /mobile/leave/permission
  // Method  POST
  //*/
  final String leavePermission = '/mobile/leave/permission';

  //**
  // APIs Name  Download File
  // Endpoint /mobile/file/{id}
  // Method  GET
  //*/
  final String downloadFileId = '/mobile/file/{id}';

  //**
  // APIs Name  Upload File
  // Endpoint /mobile/file
  // Method  POST
  // multipart/form-data
  //*/
  final String uploadFile = '/mobile/file';

  //**
  // APIs Name  Submit Leave
  // Endpoint /mobile/leave
  // Method  POST
  //*/
  final String submitLeave = '/mobile/leave';

  //**
  // APIs Name  Get Permission & History
  // Endpoint /mobile/leave/history
  // Method  POST
  //*/
  final String leaveHistory = '/mobile/leave/history';

  //**
  // APIs Name  History Detail
  // Endpoint /mobile/leave/history/{month}
  // Method  POST
  //*/
  final String leaveHistoryDetail = '/mobile/leave/history';

  //**
  // APIs Name  Leave Detail
  // Endpoint /mobile/leave/detail
  // Method  POST
  //*/
  final String leaveDetail = '/mobile/leave/detail';

  //**
  // APIs Name  Leave Detail Timeline
  // Endpoint /mobile/leave/detail/timeline
  // Method  POST
  //*/
  final String leaveDetailTimeline = '/mobile/leave/detail/timeline';

  //**
  // APIs Name  Attendance History
  // Endpoint /mobile/attendance/history
  // Method  POST
  //*/
  final String attendanceHistory = '/mobile/attendance/history';

  //**
  // APIs Name  Leave Approve
  // Endpoint /mobile/leave/detail/approve
  // Method  PATCH
  //*/
  final String leaveDetailApprove = '/mobile/leave/detail/approve';

  //**
  // APIs Name  Leave Not Approve
  // Endpoint /mobile/leave/detail/not-approve
  // Method  PATCH
  //*/
  final String leaveDetailNotApprove = '/mobile/leave/detail/not-approve';

  //**
  // APIs Name Leave Submit
  // Endpoint /mobile/leave/submit
  // Method  POST
  //*/
  final String leaveSubmit = '/mobile/leave/submit';

  // * ** Phase 2
  //**
  // APIs Name kyc
  // Endpoint /mobile/kyc
  // Method  POST
  //*/
  final String kyc = '/mobile/kyc';

  //**
  // APIs Name Is OTP
  // Endpoint /mobile/user/device/is-otp
  // Method  POST
  //*/
  final String isOtp = '/mobile/user/device/is-otp';

  //**
  // APIs Name OTP Send
  // Endpoint /mobile/otp/send
  // Method  POST
  //*/
  final String otpSend = '/mobile/otp/send';

  //**
  // APIs Name OTP Verify
  // Endpoint /mobile/otp/verify
  // Method  POST
  //*/
  final String otpVerify = '/mobile/otp/verify';

  //**
  // APIs Name kyc profile
  // Endpoint /mobile/user/kyc/profile
  // Method  POST
  //*/
  final String kycProfile = '/mobile/user/kyc/profile';

  //**
  // APIs Name is-pin-code
  // Endpoint /mobile/user/device/is-pin-code
  // Method  POST
  //*/
  final String isPinCode = '/mobile/user/device/is-pin-code';

  //**
  // APIs Name pin-code first
  // Endpoint /mobile/user/device/pin-code/first
  // Method  POST
  //*/
  final String pinCodeFirst = '/mobile/user/device/pin-code/first';

  //**
  // APIs Name pin-code verify
  // Endpoint /mobile/user/device/pin-code/verify
  // Method  POST
  //*/
  final String pinCodeVerify = '/mobile/user/device/pin-code/verify';

  //**
  // APIs Name pin-code
  // Endpoint /mobile/user/device/pin-code
  // Method  POST
  //*/
  final String pinCode = '/mobile/user/device/pin-code';
}
