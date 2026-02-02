import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:gradko_app/network/viewmodel/sync_viewmodel.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import '../../main.dart';

enum InternetQuality { disconnected, slow, connected }

class InternetStatusProvider extends ChangeNotifier {
  InternetQuality _quality = InternetQuality.connected;
  InternetQuality get quality => _quality;

  late InternetConnectionChecker _checker;
  StreamSubscription<InternetConnectionStatus>? _subscription;
  Timer? _timer;

  InternetStatusProvider({Duration checkInterval = const Duration(seconds: 10)}) {
    _checker = InternetConnectionChecker.createInstance();
    _startMonitoring(checkInterval);
  }

  void _startMonitoring(Duration interval) {
    _subscription = _checker.onStatusChange.listen((status) {
      _evaluate();
    });

    // Periodic check even if status doesn't change (to detect slowness)
    _timer = Timer.periodic(interval, (_) => _evaluate());
  }

  Future<void> _evaluate() async {
    final has = await _checker.hasConnection;
    if (!has) {
      _updateQuality(InternetQuality.disconnected);
      return;
    }

    // Now do custom latency measurement
    try {
      final sw = Stopwatch()..start();
      final res = await http.get(Uri.parse('https://www.google.com')).timeout(const Duration(seconds: 5));
      sw.stop();

      if (res.statusCode == 200) {
        final ms = sw.elapsedMilliseconds;
        // adjust threshold as per your need
        if (ms > 2000) {
          _updateQuality(InternetQuality.slow);
        } else {
          _updateQuality(InternetQuality.connected);
        }
      } else {
        _updateQuality(InternetQuality.disconnected);
      }
    } catch (e) {
      _updateQuality(InternetQuality.disconnected);
    }
  }

  void _updateQuality(InternetQuality newQuality) {
    if (_quality != newQuality) {
      _quality = newQuality;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _timer?.cancel();
    _checker.dispose();
    super.dispose();
  }
}
