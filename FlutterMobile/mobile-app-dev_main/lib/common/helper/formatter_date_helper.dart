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
