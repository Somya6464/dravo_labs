import 'package:flutter/material.dart';
import 'package:gradko_app/screens/auth/login_screen.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/navigation_helper.dart';
import 'package:gradko_app/utils/shared_pref_helper.dart';

import 'dashboard.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    _navigate();
    super.initState();
  }

  void _navigate() async{
    final bool isLoggedIn  = await SharedPrefHelper.isLoggedIn();
    await Future.delayed(const Duration(seconds: 2),(){
      if(isLoggedIn){
        _goNext(const Dashboard(isFromSyncing: false,));
      }else {
        _goNext(const LoginScreen());
      }
    });
  }

  void _goNext(Widget destination) {
    NavigationHelper.navigateWithReplace(context, destination);
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
          child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.6,
              child: SizedBox()
              /* Image.asset("assets/images/gradko_logo.png") */)),
    );
  }
}
