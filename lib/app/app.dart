
import 'package:mvvm_sec/services/databaseService.dart';
import 'package:mvvm_sec/services/myservice.dart';

import 'package:mvvm_sec/ui/screens/splash/splashview.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';

import '../services/api_services.dart';
import '../services/user_service.dart';



@StackedApp(
  routes: [
    MaterialRoute(page: Splashview, initial: true),


  ],
  dependencies: [
    LazySingleton(classType: ApiService),
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: UserService),
    LazySingleton(classType: Databaseservice),
    LazySingleton(classType: Myservice)
  ],
)
// add services to dependencies and create getter in utils.dart
class AppSetUp {}
