import 'package:flutter/material.dart';
import 'package:untitled/login/welcome.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    openApp();
  }

  void openApp() async{
    await Future.delayed(const Duration(seconds: 2));
    startApp();
  }

  void startApp()
  {
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute (builder: (route) => const Welcome(),),(route) => false,);

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(83, 177, 117, 1),
      body: Center(child: Image.asset('assets/images/img_2.png',width: 300,)),
    );
  }
}
