import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';

extension ProvidersExtension on BuildContext {
  AppProvider get appProvider => read<AppProvider>();
}
