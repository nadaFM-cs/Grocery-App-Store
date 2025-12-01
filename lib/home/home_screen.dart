import 'package:flutter/material.dart';
import 'package:untitled/widgets/product.dart';
import 'package:untitled/widgets/sections_of_offers.dart';

import '../signup/sign_up.dart';
import '../widgets/my_button.dart';
import '../widgets/my_text_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController search =TextEditingController();

 List exclusiveOffer = [
   {
     'name' : 'Organic Bananas',
     'icon' : 'assets/images/img_13.png',
     'quantity' : '7',
     'unit' : 'pcs, Prices',
     'price' : '\$1.99 ',
   },
   {
     'name' : 'Red Apple',
     'icon' : 'assets/images/img_14.png',
     'quantity' : '1',
     'unit' : 'kg, Prices',
     'price' : '\$4.99 ',
   }
 ];


 List bestSelling =[
   {
     'name' : 'Bell Pepper Red',
     'icon' : 'assets/images/img_15.png',
     'quantity' : '1',
     'unit' : 'kg, Prices',
     'price' : '\$4.99 ',
   },
   {
     'name' : 'Ginger',
     'icon' : 'assets/images/img_16.png',
     'quantity' : '250',
     'unit' : 'gm, Prices',
     'price' : '\$4.99 ',
   }

 ];




  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              SizedBox(height: 60,),
              Row(

                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/img_5.png',width: 30,height: 30,),

                ],
              ),

          SizedBox(height: 30,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Container(
              height: 52,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(15),
              ),


              child: TextField(
                controller: search,
                decoration: InputDecoration(
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: '  Search Store',
                    hintStyle: TextStyle(color: Colors.grey[600],fontSize: 17)
                ),
              ),
            ),
          ),


              SizedBox(height: 15,),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Container(
                  width: double.maxFinite,
                  height: 115,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(15),
                  ),


                  child:
                    Image.asset('assets/images/img_17.png'),
                ),
              ),


              SectionsOfOffers(title: 'Exclusive Offers',
                  padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 20),
                  showAllBtn: true,
                  onPressed: (){}),


              SizedBox(
                height: 250,

                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    itemCount: exclusiveOffer.length,

                    itemBuilder: (context , index) {

                      var obj =exclusiveOffer [index] as Map? ?? {};
                      return Product(obj: obj, onPressed: () {

                      }, onCart: () {  },);
                }),

              ),


            ],
          ),
        ),
      ),

    );
  }
}
