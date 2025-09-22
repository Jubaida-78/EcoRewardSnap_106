import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'wastelistpage.dart';
import 'welcomepage.dart';
class AddWastePage extends StatefulWidget {
  const AddWastePage({super.key});

  @override

  State<AddWastePage> createState() => _AddWastePageState();
}

class _AddWastePageState extends State<AddWastePage> {
  final wasteController=TextEditingController();
  int calculateScore(String wasteType){
    wasteType=wasteType.toLowerCase();
    if (wasteType.contains('plastic')) return 30;
    if (wasteType.contains('organic')) return 20;
    if (wasteType.contains('metal')) return 25;
    if (wasteType.contains('paper')) return 10;
    return 5;
  }
  Future<void>saveWaste()async{
    final user=Supabase.instance.client.auth.currentUser;
    if (user==null){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("You are not logged in")),);
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>WelcomePage()),
      );return;
    }
    final wasteType=wasteController.text.trim();
    if (wasteType.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter a waste type")),
      );return;
    }
    try{
      int score=calculateScore(wasteType);
      await Supabase.instance.client.from('wastes').insert({
        'user_id': user.id,
        'score': score,
        'type': wasteType,
        'created_at': DateTime.now().toIso8601String(),
      });
      wasteController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Waste saved! Score:$score")),
      );
      //   MaterialPageRoute(builder: ()=>WasteListPage()),
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/bg.jpg',fit: BoxFit.cover),
          ),

          SafeArea(
            child: Column(
              children: [
                SizedBox(height:250),
                Text("Enter Waste Items",
                  style: TextStyle(fontSize:26,fontWeight: FontWeight.bold,color: Colors.green,),
                ),
                Padding(
                  padding: EdgeInsets.all(20),
                  child: TextField(
                    controller: wasteController,
                    decoration: InputDecoration(
                      labelText: "Waste Type",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: ()=>Navigator.pop(context),
                      child: Text("Back",style: TextStyle(color: Colors.green),),
                    ),
                    ElevatedButton(
                      onPressed: saveWaste,
                      child: Text("Save",style: TextStyle(color: Colors.green),),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

