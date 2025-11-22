import 'package:intl/intl.dart';

String formatterServerHelper(DateTime date) {
  final DateFormat formatterServer = DateFormat('yyyy-MM-dd HH:mm:ss');

  return formatterServer.format(date).toString();
}

String formatteryyyyMMddHelper(DateTime date) {
  final DateFormat formatterServer = DateFormat('yyyy-MM-dd');

  return formatterServer.format(date).toString();
}

String formatterddMMyyyyHelper(DateTime date) {
  final DateFormat formatterServer = DateFormat('dd/MM/yyyy');

  return formatterServer.format(date).toString();
}

String formatterddHHmmHelper(DateTime date) {
  final DateFormat formatterServer = DateFormat('HH:mm');

  return formatterServer.format(date).toString();
}

String formatterHHmmHelper(DateTime date) {
  final DateFormat formatterServer = DateFormat('HH:mm');

  return formatterServer.format(date).toString();
}

String formatterddMMyyyHHmmHelper(DateTime date) {
  final DateFormat formatterServer = DateFormat('dd/MM/yyyy HH:mm');

  return formatterServer.format(date).toString();
}
