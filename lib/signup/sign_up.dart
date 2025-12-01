import 'package:flutter/material.dart';
import 'package:untitled/home/home_screen.dart';
import 'package:untitled/widgets/my_button.dart';
import 'package:untitled/widgets/my_text_field.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {

  TextEditingController userName =TextEditingController();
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
              Text('Sign Up',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 35,
                  fontWeight: FontWeight.w600,
                ),),



              Text(
                'Enter your credentials to continue',
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.w500
                ),
              ),
              SizedBox(height: 20,),

              MyTextField(
                title: 'Username',
                hintTxt: 'Enter your name',
                txtController: userName,
                obscureText: isShowed,
                keyboardType: TextInputType.name,
              ),

              SizedBox(height: 30,),

              MyTextField(
                txtController: email,
                title: 'Email',
                hintTxt: 'Enter your email',
                obscureText: isShowed,
                keyboardType: TextInputType.emailAddress,


              ),

              SizedBox(height: 30,),

              MyTextField(
                txtController: password,
                title: 'Password',
                hintTxt: 'Enter your Password',
                obscureText: !isShowed,
                keyboardType: TextInputType.number,


              ),

              SizedBox(height: 15,),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [

                  RichText(text: TextSpan(
                      style: TextStyle(
                          color: Color.fromRGBO(83, 177, 117, 1),
                          fontSize: 15,
                          fontWeight: FontWeight.w600
                      ),
                      children: [
                        TextSpan(text: 'By continuing you agree to our ',
                          style: TextStyle(
                              color: Colors.grey[700],
                              fontSize: 16,
                              fontWeight: FontWeight.w400
                          ),
                        ),
                        TextSpan(text: 'Terms of Services\n',
                          style: TextStyle(
                              color: Color.fromRGBO(83, 177, 117, 1),
                              fontSize: 14,
                              fontWeight: FontWeight.w400
                          ),
                        ),
                        TextSpan(text: 'and ',
                          style: TextStyle(
                              color: Colors.grey[700],
                              fontSize: 16,
                              fontWeight: FontWeight.w400
                          ),
                        ),
                        TextSpan(text: 'Privacy Policy',
                          style: TextStyle(
                              color: Color.fromRGBO(83, 177, 117, 1),
                              fontSize: 14,
                              fontWeight: FontWeight.w400
                          ),
                        ),
                      ]
                  )),


                ],
              ),



              SizedBox(height: 20,),


              MyButton(title: 'Sign up', onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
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
                        'Already have an account? ',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.w600
                        ),
                      ),

                      SizedBox(width: 8,),

                      Text(
                        'Sign up',
                        style: TextStyle(
                            color: Color.fromRGBO(83, 177, 117, 1),
                            fontSize: 15,
                            fontWeight: FontWeight.w600
                        ),
                      ),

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
