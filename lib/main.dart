//import 'package:appspector/appspector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradko_app/network/viewmodel/auth_viewmodel.dart';
import 'package:gradko_app/network/viewmodel/batch_viewmodel.dart';
import 'package:gradko_app/network/viewmodel/internet_status_provider.dart';
import 'package:gradko_app/network/viewmodel/location_viewmodel.dart';
import 'package:gradko_app/network/viewmodel/projects_viewmodel.dart';
import 'package:gradko_app/network/viewmodel/sync_viewmodel.dart';
import 'package:gradko_app/providers/database_provider.dart';
import 'package:gradko_app/screens/dashboard.dart';
import 'package:gradko_app/screens/splash_screen.dart';
import 'package:provider/provider.dart';

import 'network/viewmodel/tube_viewmodel.dart';
import 'utils/navigation_helper.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //runAppSpector();
  await DatabaseProvider().getDatabase();
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (_) => InternetStatusProvider()),
    ChangeNotifierProvider(create: (_) => AuthViewmodel()),
    // ChangeNotifierProvider(create: (_) => SyncViewmodel()..startMonitoring()),
    ChangeNotifierProvider(create: (_) => ProjectsViewmodel()),
    ChangeNotifierProvider(create: (_) => BatchViewmodel()),
    ChangeNotifierProvider(create: (_) => LocationViewmodel()),
    ChangeNotifierProvider(create: (_) => TubeViewmodel()),
  ], child: const GradkoApp()));
}

// void runAppSpector() {
//   final config = Config()
//     ..iosApiKey = "ios_MDBkYzVlZTEtNjRlNS00MmM4LWI4MDAtOTc2ZWZjNTEyYWY5"
//     ..androidApiKey = "Your Android API_KEY";

//   // If you don't want to start all monitors you can specify a list of necessary ones
//   config.monitors = Monitors.all();

//   AppSpectorPlugin.run(config);
// }

class GradkoApp extends StatelessWidget {
  const GradkoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider<SyncViewmodel>(create: (_) => SyncViewmodel()..startMonitoring(context))],
      child: ScreenUtilInit(
        designSize: const Size(375, 899),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return GestureDetector(
            onTap: () => NavigationHelper.removeKeyboard(),
            behavior: HitTestBehavior.opaque,
            child: MaterialApp(
              navigatorKey: navigatorKey,
              debugShowCheckedModeBanner: false,
              title: 'Gradko',
              routes: {'/dashboard': (context) => const Dashboard()},
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
                useMaterial3: true,
                pageTransitionsTheme: PageTransitionsTheme(builders: {TargetPlatform.android: CupertinoPageTransitionsBuilder(), TargetPlatform.iOS: CupertinoPageTransitionsBuilder()}),
                textTheme: const TextTheme(
                  bodyMedium: TextStyle(fontFamily: 'Rajdhani'),
                ),
              ),
              home: const SplashScreen(),
            ),
          );
        },
      ),
    );
  }
}
