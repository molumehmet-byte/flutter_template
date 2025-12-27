import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkHelper {
  static final Connectivity _connectivity = Connectivity();

  static Future<bool> get isOnline async {
    final results = await _connectivity.checkConnectivity();
    return results.any((result) => result != ConnectivityResult.none);
  }
}
