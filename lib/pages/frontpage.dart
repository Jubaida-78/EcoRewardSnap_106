import 'package:flutter/material.dart';
//import 'welcome_page.dart';
import 'authpage.dart';
class FrontPage extends StatelessWidget {
  const FrontPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size=MediaQuery.of(context).size;
    final height=size.height;
    final width=size.width;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset('assets/logo.jpg',fit: BoxFit.fill),
          ),
          Center(
            child: Column(
              children: [
                SizedBox(height: height * 0.4),
                Text('EcoRewardSnap', style: TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.white, fontSize: 28),),
                SizedBox(height: 0.2),
                Text('Click, Sort, Recycle, Earn – For a Greener Tomorrow', style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.normal, fontSize: 16),),
                SizedBox(height: height * 0.4),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.green,
                      minimumSize: Size(200, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>AuthPage()));
                    },child: Text('Next')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
