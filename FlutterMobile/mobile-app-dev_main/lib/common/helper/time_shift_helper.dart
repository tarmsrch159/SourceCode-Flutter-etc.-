List splitedTime(strTime) {
  var string = strTime;
  final splitted = string.split(':');
  return splitted;
}

String splitedTimeHourString(strTime) {
  var string = strTime;
  final splitted = string.split(':');
  return splitted[0].toString();
}

String splitedTimeMinuteString(strTime) {
  var string = strTime;
  final splitted = string.split(':');
  return splitted[1].toString();
}
