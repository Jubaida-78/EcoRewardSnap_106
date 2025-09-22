import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
class RecyclePage extends StatefulWidget {
  const RecyclePage({super.key});

  @override
  State<RecyclePage> createState() => _RecyclePageState();
}

class _RecyclePageState extends State<RecyclePage> {
  Future<List<Map<String,dynamic>>>getWastes()async{
    try{
      final res=await Supabase.instance.client
          .from('wastes')
          .select()
          .order('created_at',ascending: false);
      debugPrint('recycle getWastes raw:$res');
      if (res is List){
        return res.map((e)=>Map<String,dynamic>.from(e)).toList();
      }
      if (res is Map && res['data'] is List) {
        return List<Map<String,dynamic>>.from(res['data']);
      }return [];
    }catch(e) {
      debugPrint('recycle getWastes error:$e');
      return [];
    }
  }
  String recycleOutput(String type){
    switch (type.toLowerCase()){
      case 'plastic':
        return 'Recycled into Reusable Bottles';
      case 'glass':
        return 'Recycled into Glass Jars';
      case 'metal':
        return 'Recycled into tools & Cans';
      case 'paper':
        return 'Recycled into Notebooks';
      case 'e-waste':
        return 'Recycled into Refurbished Parts';
      default:
        return 'Recycled into Eco-friendly Products';
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recycle Center ♻️',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/bg.jpg',fit: BoxFit.cover,),
          ),
          FutureBuilder<List<Map<String,dynamic>>>(
            future: getWastes(),
            builder: (context,snapshot){
              if (snapshot.connectionState==ConnectionState.waiting){
                return Center(child: CircularProgressIndicator());
              }
              final wastes=snapshot.data ??[];
              if (wastes.isEmpty) {
                return Center(
                  child: Text('No waste items yet.',style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,),
                  ),
                );
              }
              return ListView.builder(
                itemCount: wastes.length,
                itemBuilder: (context,i){
                  final w=wastes[i];
                  return Card(
                    margin: EdgeInsets.all(12),
                    child: ListTile(
                      title: Text(w['type']),
                      subtitle: Text(recycleOutput(w['type'])),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

