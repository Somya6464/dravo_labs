//import 'package:appspector/appspector.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:gradko_app/network/viewmodel/internet_status_provider.dart';
import 'package:provider/provider.dart';

class ConnectionValidator {
  Future<bool> check({required BuildContext context}) async {
    final connectivityResults = await Connectivity().checkConnectivity();

    // Make sure we have at least one result
    if (connectivityResults.isEmpty) return false;

    // Access your provider safely (read only)
    final quality = context.read<InternetStatusProvider>().quality;

    // Check if any of the active connections are usable
    final hasInternetConnection = connectivityResults.any((result) =>
        result == ConnectivityResult.mobile ||
        result == ConnectivityResult.wifi ||
        result == ConnectivityResult.ethernet);

    if (hasInternetConnection) {
      // Treat slow quality as offline for app operations
      return quality != InternetQuality.slow;
    }

    // No valid connection type
    return false;
  }
}
