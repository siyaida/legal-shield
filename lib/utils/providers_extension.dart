import 'package:flutter/material.dart';
import 'package:legal_shield/providers/user_provider.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';

extension ProvidersExtension on BuildContext {
  AppProvider get appProvider => read<AppProvider>();
  UserProvider get userProvider => read<UserProvider>();
}
