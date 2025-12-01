import 'package:flutter/material.dart';
import 'package:untitled/home/home_screen.dart';

class BotttomBar extends StatefulWidget {
  const BotttomBar({super.key});

  @override
  State<BotttomBar> createState() => _BotttomBarState();
}

class _BotttomBarState extends State<BotttomBar> with SingleTickerProviderStateMixin{
  
  TabController? controller ;
  int selectTab = 0;
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = TabController(length: 5, vsync: this);
    controller?.addListener((){
      selectTab =controller?.index ?? 0;
      setState(() {

      });
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller?.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TabBarView(
          controller: controller,
          children: [
        HomeScreen(),
            Container(),
            Container(),
            Container(),
            Container(),
      ]),
      bottomNavigationBar:
      Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(15),topRight: Radius.circular(15)),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 3,
              offset: Offset(0, -2),
            )
          ]
        ),
        child: BottomAppBar(
          color: Colors.transparent,
          elevation: 0,
          child: TabBar(
              controller: controller,
              indicatorColor: Colors.transparent,
              indicatorWeight: 1,
              labelColor:  Color.fromRGBO(83, 177, 117, 1),
              labelStyle: TextStyle(
                color:  Color.fromRGBO(83, 177, 117, 1),
                fontSize: 12,
                fontWeight: FontWeight.w600
              ),

              unselectedLabelColor: Colors.grey[700],
              unselectedLabelStyle: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 12,
                  fontWeight: FontWeight.w600
              ),
              tabs: [

            Tab(
              text: 'Shop',
              icon: Image.asset('assets/images/img_7.png',
                  width: 25,
                height: 25,
                color: selectTab == 0 ? Color.fromRGBO(83, 177, 117, 1) :  Colors.grey[700],
              ),
            ),

                Tab(
                  text: 'Explore',
                  icon: Image.asset('assets/images/img_12.png',
                      width: 25,
                    height: 25,
                    color: selectTab == 1 ? Color.fromRGBO(83, 177, 117, 1) :  Colors.grey[700],
                  ),
                ),

                Tab(
                  text: 'Cart',
                  icon: Image.asset('assets/images/img_11.png',
                      width: 25,
                    height: 25,
                    color: selectTab == 2 ? Color.fromRGBO(83, 177, 117, 1) :  Colors.grey[700],
                  ),
                ),

                Tab(
                  text: 'Favourites',
                  icon: Image.asset('assets/images/img_9.png',
                      width: 25,
                    height: 25,
                    color: selectTab == 3 ? Color.fromRGBO(83, 177, 117, 1) :  Colors.grey[700],
                  ),
                ),

                Tab(
                  text: 'Account',
                  icon: Image.asset('assets/images/img_10.png',
                      width: 25,
                    height: 25,
                    color: selectTab == 4 ? Color.fromRGBO(83, 177, 117, 1) :  Colors.grey[700],
                  ),
                ),
          ]),
        ),
      ),
      
    );
  }
}
