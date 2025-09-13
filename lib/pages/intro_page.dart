import 'package:flutter/material.dart';

import 'home_page.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //logo
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: Image.asset(
              'lib/images/food.png' ,
                height: 240,
                width: double.infinity,
                fit: BoxFit.cover,
              )),

              const SizedBox(height: 48,),
              //title
             const Text(
                'Just Do It',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
             ),

              const SizedBox(height: 24,),

              //subtitle
              const Text(
                'Taste That Brings You Home',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),


              const SizedBox(height: 48,),
              //start now button
              GestureDetector(
                onTap: () => Navigator.push(context,MaterialPageRoute(
                    builder: (context) => HomePage() )),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.red[900],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding:  const EdgeInsets.all(25.0),
                  child: const Center(
                    child: const Text('Show Now'
                    ,style: TextStyle(color: Colors.white,
                      fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  )
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}
