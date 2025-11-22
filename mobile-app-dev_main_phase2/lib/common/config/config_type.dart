var actionTypeConfig = [
  {'actionType': 1, 'actionTypeName': 'TODO'},
  {'actionType': 2, 'actionTypeName': 'DOING'},
  {'actionType': 3, 'actionTypeName': 'DONE'}
];

var statusApprove = [
  // {'status': 3, 'stautsName': 'Waiting Approve 3'},
  {'status': 101, 'stautsName': 'Waiting Approve'},
  {'status': 102, 'stautsName': 'Approve'},
  {'status': 103, 'stautsName': 'Not Approve'},
  {'status': 100, 'stautsName': 'Save Draft'},
  {'status': 104, 'stautsName': 'Reject'},
  {'status': 105, 'stautsName': 'Cancel'},
];

var listWorkingPeriod = [
  {'name': 'เลือกช่วงเวลาการทำงาน', "typeId": 0},
  {'name': 'Normal Time', "typeId": 1},
  {'name': 'Break Time', "typeId": 2},
  {'name': 'Over Time', "typeId": 3},
];

var typeNotification = [
  {'name': 'Normal Time', "typeId": 1, "typeName": "LeaveOnline"},
  {'name': 'Travel Allowance', "typeId": 3, "typeName": "TravelAllowance"},
  {'name': 'Time Attendance', "typeId": 4, "typeName": "TimeAttendance"},
];

// Waiting Approve = 101
// Approve =102
// Not Approve=103