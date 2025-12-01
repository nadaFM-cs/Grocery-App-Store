import 'package:flutter/material.dart';
import 'package:untitled/home/botttom_bar.dart';
import 'package:untitled/home/home_screen.dart';
import 'package:untitled/signup/sign_up.dart';
import 'package:untitled/widgets/my_button.dart';
import 'package:untitled/widgets/my_text_field.dart';

class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {

  TextEditingController email =TextEditingController();
  TextEditingController password =TextEditingController();
  bool isShowed =false;


  @override
  Widget build(BuildContext context) {

    return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,

            ),
            backgroundColor: Colors.white,
            body: SingleChildScrollView(
              child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/img_5.png',width: 50,),
                      ],
                    ),
                    SizedBox(
                      height: 50,
                    ),
                    Text('Log In',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 35,
                      fontWeight: FontWeight.w600,
                    ),),
              
                    SizedBox(height: 20,),
              
                    Text(
                      'Enter your email and password',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        fontWeight: FontWeight.w500
                      ),
                    ),
                    SizedBox(height: 20,),

                    MyTextField(
                      title: 'Email',
                      hintTxt: 'Enter your email',
                      txtController: email,
                      obscureText: isShowed,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    SizedBox(height: 50,),

                    MyTextField(
                      txtController: password,
                      title: 'Password',
                      hintTxt: 'Enter your Password',
                      obscureText: !isShowed,
                      keyboardType: TextInputType.number,


                    ),



                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(onPressed: (){

                        }, child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                              color: Colors.grey[700],
                              fontSize: 12,
                              fontWeight: FontWeight.w400
                          ),
                        ),),
                      ],
                    ),

                    SizedBox(height: 20,),

              
                    MyButton(title: 'Log In', onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const BotttomBar()));
                    }),

                    SizedBox(height: 8,),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(onPressed: (){

                        }, child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            Text(
                              'Don\'t have an account? ',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600
                              ),
                            ),

                            SizedBox(width: 4,),

                            TextButton(onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUp()));
                            }, child: Text(
                              'Sign up',
                              style: TextStyle(
                                  color: Color.fromRGBO(83, 177, 117, 1),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600
                              ),
                            ),)


                          ],
                        ),),
                      ],
                    ),

                  ],
                ),
              ),
            ),
    
    );
  }
}
