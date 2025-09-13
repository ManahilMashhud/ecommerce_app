import 'package:ecommerce_app/components/bottom_nav_bar.dart';
import 'package:ecommerce_app/pages/shop_page.dart';
import 'package:flutter/material.dart';

import 'card_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // this selected index is to control the bottom nav bar
  int _selectedIndex = 0;

  //this method will update over selected index
  // when the user tap on the bottom bar
  void navigateBottomBar(int index){
    setState(() {
      _selectedIndex = index;
    });
  }

  //pages to display
  final List<Widget> _pages = [
    //shop page
    const Shoppage(),

    //card page
    const  CartPage(),

  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: MyBottomNavBar(
        onTabChange: (index) =>  navigateBottomBar(index),
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
     leading: Builder(
       builder: (context) {
         return IconButton(
             icon: const Padding(
               padding:  EdgeInsets.only(left:  12.0),
               child: Icon(Icons.menu , // yahan padding add karni he
                 color: Colors.black,),
             ),
            onPressed: () {
               Scaffold.of(context).openDrawer();
            },
         );
       }
     ),
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                //logo
                DrawerHeader(
                  child: Image.asset('lib/images/food.png',

                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child:  Divider(
                    color: Colors.transparent,
                  ),
                ),


                //other pages
                Padding(
                  padding:  const EdgeInsets.only(left: 25.0),
                  child: ListTile(
                    leading: Icon(Icons.home,
                      color: Colors.red[900],
                    ),
                    title: Text('Home',

                      style:  TextStyle(color: Colors.red[900],),
                    ),
                  ),
                ),

                Padding(
                  padding:  const EdgeInsets.only(left: 25.0),
                  child: ListTile(
                    leading: Icon(
                      Icons.info,
                      color: Colors.red[900],
                    ),
                    title: Text(
                      'About',
                      style:  TextStyle(color: Colors.red[900],),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.only(left: 25.0, bottom: 25),
              child: ListTile(
                leading: Icon(
                  Icons.logout,
                  color: Colors.red[900],
                ),
                title: Text(
                  'Logout',
                  style:  TextStyle(color: Colors.red[900],),
                ),
              ),
            ),


          ],
        ),
      ),
      body: _pages[_selectedIndex],
    );
  }
}
