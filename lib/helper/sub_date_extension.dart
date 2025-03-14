import 'package:intl/intl.dart';

extension SubDateExtension on String {
  DateTime get _date => DateTime.parse(this);
  String get formatSub => DateFormat.yMMMd().format(_date);
}
