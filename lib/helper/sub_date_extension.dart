import 'package:intl/intl.dart';

extension SubDateExtension on DateTime {
  String get formatSub => DateFormat.yMMMd().format(this);
}
