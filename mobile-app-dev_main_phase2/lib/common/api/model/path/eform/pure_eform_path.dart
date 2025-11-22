abstract class PureEFormServices {
  // * Time attendance request forms.
  fetchTimeAttendanceRequestForms({required final params});

  // * Get forms time attendance.
  fetchGetFormsTimeAttendanceRequestForms({required final params});

  // * Save forms time attendance
  saveFormsTimeAttendanceRequestForms({required final params});

  // * Submit forms time attendance
  submitFormsTimeAttendanceRequestForms({required final params});

  // * Get Approver
  fetchGetApprover({required final params});

  // * Fetch notification
  fetchNotification({required final params});

  // * Fetch notification is read
  fetchNotificationIsRead({required final params});

  // * Travel allowance
  fetchTravelAllowanceRequestForms({required final params});

  // * Travel allowance request
  fetchGetFormsTravelAllowanceRequestForms({required final params});

  // * Get common location list
  fetchGetCommonLocationList({required final params});

  // * Save form travel allowance
  saveFormsTravelAllowanceRequestForms({required final params});

  // * Submit form travel allowance
  submitFormsTravelAllowanceRequestForms({required final params});

  // * Search self task
  fetchSearchSelfTask({required final params});

  // * Approve
  eformApprove({required final params});

  // * Not approve
  eformNotApprove({required final params});

  // * Reject
  eformReject({required final params});

  // * Delete
  eformDelete({required final params});
}
