import 'package:mvvm_sec/services/databaseService.dart';
import 'package:mvvm_sec/services/myservice.dart';
import 'package:mvvm_sec/services/connectivity_service.dart';
import 'package:mvvm_sec/ui/screens/login/login_view.dart';
import 'package:mvvm_sec/ui/screens/productView/productView.dart';
import 'package:mvvm_sec/ui/screens/splash/splashview.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import '../services/api_services.dart';
import '../services/user_service.dart';

@StackedApp(
  routes: [
    MaterialRoute(page: Splashview, initial: true),
    MaterialRoute(page: LoginView),
    MaterialRoute(page: ProductView),
  ],
  dependencies: [
    LazySingleton(classType: ApiService),
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: UserService),
    LazySingleton(classType: Databaseservice),
    LazySingleton(classType: Myservice),
    LazySingleton(classType: ConnectivityService),
  ],
)
class AppSetUp {}
