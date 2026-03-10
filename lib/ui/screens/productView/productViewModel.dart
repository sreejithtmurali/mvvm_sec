import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:mvvm_sec/app/utils.dart';
import 'package:stacked/stacked.dart';
import '../../../models/RespProduct.dart';

class Productviewmodel extends BaseViewModel {
  final String name;
  List<Products>? productlist = [];
  bool isOnline = true;
  StreamSubscription? _connectivitySubscription;

  Productviewmodel(this.name);

  Future<void> init() async {
    // Check initial connectivity
    final result = await connectivityService.checkConnectivity();
    _updateConnectionStatus(result);

    // Subscribe to changes
    _connectivitySubscription = connectivityService.connectionStream.listen((result) {
      _updateConnectionStatus(result);
      notifyListeners();
      
      // If we just came back online and list is empty, fetch products
      if (isOnline && (productlist == null || productlist!.isEmpty)) {
        fetchProducts();
      }
    });

    if (isOnline) {
      await fetchProducts();
    } else {
      setBusy(false);
    }
  }

  void _updateConnectionStatus(ConnectivityResult result) {
    isOnline = result != ConnectivityResult.none;
  }

  Future<void> fetchProducts() async {
    try {
      setBusy(true);
      productlist = await apiservice.fetchProducts();
      setBusy(false);
    } catch (e) {
      setBusy(false);
      setError(e.toString());
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }
}
