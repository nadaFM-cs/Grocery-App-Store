import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:untitled/login/log_in.dart';
import 'package:untitled/signup/sign_up.dart';

import '../widgets/my_button.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Image.asset('assets/images/img_3.png',
          fit: BoxFit.cover,
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.end,

            children: [
              
              Image.asset('assets/images/img_4.png',width: 60,height: 60,),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Welcome\nto our store',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 48,
                    fontWeight: FontWeight.w600
                  ),
                  ),
                ],
              ),


              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Get your groceries in as fast as one hour',
                    style: TextStyle(
                        color: const Color(0xffFCFCFC).withOpacity(0.7),
                        fontSize: 16,
                        fontWeight: FontWeight.w500
                    ),
                  ),
                ],
              ),


              SizedBox(height: 20,),
              
              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: MyButton(title: 'Get Started', onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const LogIn()));
                },),
              ),

              const SizedBox(height: 50,),
            ],
          )
        ],
      ),
    );
  }
}
