import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
class WasteListPage extends StatefulWidget {
  const WasteListPage({super.key});
  @override
  State<WasteListPage> createState() => _WasteListPageState();
}

class _WasteListPageState extends State<WasteListPage> {
  Future<List<Map<String,dynamic>>>getWastes()async{
    try{
      final res=await Supabase.instance.client.from('wastes').select().order('created_at',ascending: false);
      debugPrint('getWastes raw:$res');
      if (res is List) return res.map((e)=>Map<String,dynamic>.from(e)).toList();
      if (res is Map && res['data'] is List) return List<Map<String,dynamic>>.from(res['data']);
      return [];
    }catch(e){
      debugPrint('getWastes error:$e');return[];
    }
  }
  Future<void> deleteWaste(dynamic id)async{
    try{
      debugPrint('Deleting id:$id');
      await Supabase.instance.client.from('wastes').delete().eq('id',id);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Deleted')));
      setState(() {});
    }catch(e){
      debugPrint('deleteWaste error:$e');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Delete error:$e')));
    }
  }
  Future<void>updateWaste(dynamic id,String newType)async{
    try{
      debugPrint('Updating id:$id to $newType');
      await Supabase.instance.client.from('wastes').update({'type':newType}).eq('id',id);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Updated')));
      setState(() {});
    }catch(e){
      debugPrint('updateWaste error:$e');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Update error:$e')));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Waste List',style: TextStyle(color: Colors.white)),backgroundColor: Colors.green),
      body: FutureBuilder<List<Map<String,dynamic>>>(
        future: getWastes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState==ConnectionState.waiting) return Center(child: CircularProgressIndicator());
          final wastes=snapshot.data??[];
          if (wastes.isEmpty) return Center(child: Text('No waste items yet.'));
          return ListView.builder(
            itemCount: wastes.length,
            itemBuilder: (context, index){
              final w=wastes[index];
              return ListTile(
                title: Text('${w['type']} (Score:${w['score']})',style: TextStyle(color: Colors.red)),
                subtitle: Text('User ID:${w['user_id']}'),
                trailing: Row(mainAxisSize: MainAxisSize.min,children: [
                  IconButton(icon: Icon(Icons.edit), onPressed: ()=>updateWaste(w['id'],'${w['type']} (Updated)')),
                  IconButton(icon: Icon(Icons.delete), onPressed: ()=>deleteWaste(w['id'])),
                ]),
              );
            },
          );
        },
      ),
    );
  }
}


