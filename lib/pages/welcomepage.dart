import 'package:app/pages/recyclepage.dart';
import 'package:flutter/material.dart';
import 'AuthPage.dart';
import 'addwastepage.dart';
import 'wastelistpage.dart';
import 'leaderboardpage.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  Future<void> logout(BuildContext context)async
  {
    await Supabase.instance.client.auth.signOut();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) =>AuthPage()),);
  }
  @override
  Widget build(BuildContext context) {
   final size=MediaQuery.of(context).size;
   final height=size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("Welcome",style: TextStyle(color: Colors.white),),
        actions: [
          IconButton(
            icon: Icon(Icons.exit_to_app ,color: Colors.white),
            tooltip: "Logout",
            onPressed: () =>logout(context),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/ecorewards.png',height: 5,width: 5,),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: height*0.07),
                Text('🍃Welcome',
                  style: TextStyle(fontWeight: FontWeight.bold,color: Colors.green,fontSize: 28),),
                SizedBox(height: 0.01),
                Text('to Smart Bin System',
                  style: TextStyle(color: Colors.green,fontWeight: FontWeight.normal,fontSize: 18),
                ),
                SizedBox(height:height*0.01),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.green,
                    minimumSize: Size(200, 50),
                  ),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>AddWastePage()),);
                  },child: Text('Add Waste'),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.green,
                    minimumSize:  Size(200, 50),
                  ),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>WasteListPage()),);
                  },child: Text('Waste List'),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.green,
                    minimumSize: Size(200, 50),),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>LeaderboardPage()),);
                  },child: Text('Leaderboard'),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.green,
                    minimumSize: Size(200, 50),
                  ),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>RecyclePage()),);
                  }, child:
                Text('Recycle Center'),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
