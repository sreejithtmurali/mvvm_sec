
import 'package:mvvm_sec/app/app.router.dart';
import 'package:mvvm_sec/app/utils.dart';
import 'package:stacked/stacked.dart';

class SplashViewModel extends BaseViewModel {

  init() async {
    await Future.delayed(Duration(seconds: 3));
   // navigationService.navigateTo(Routes.productview);
    navigationService.navigateToLoginView();
  }
}
