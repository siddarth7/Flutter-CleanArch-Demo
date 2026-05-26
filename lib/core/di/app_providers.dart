import 'package:provider/single_child_widget.dart';

import '../../features/auth/di/auth_injection.dart';
import '../../features/farmer/di/farmer_injection.dart';

class AppProviders {
  static List<SingleChildWidget> get providers {
    return [
      ...AuthInjection.providers,
      ...FarmerInjection.providers,
    ];
  }
}
