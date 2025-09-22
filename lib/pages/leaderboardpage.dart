import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'welcomepage.dart';
class LeaderboardPage extends StatefulWidget {
  const LeaderboardPage({super.key});
  @override
  State<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardPageState extends State<LeaderboardPage> {
  Future<List<Map<String,dynamic>>>getLeaderboard()async{
    try{
      final res=await Supabase.instance.client
          .from('leaderboard')
          .select('user_id,total_score')
          .order('total_score',ascending: false);
      if(res is List) return res.map((e)=>Map<String,dynamic>.from(e)).toList();
      if (res is Map && res['data'] is List) return List<Map<String,dynamic>>.from(res['data']);
      return [];
    }catch(e){
      debugPrint('getLeaderboard error:$e');
      return [];
    }
  }
  Map<String, dynamic> voucherType(int score) {
    if (score >=100) return {'text':'Air Ticket','color':Colors.blue};
    if (score >= 50) return {'text': 'Shopping Voucher','color':Colors.orange};
    return {'text':'Medical Voucher','color': Colors.red};
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text('Leaderboard',
          style: TextStyle(color: Colors.white)),backgroundColor: Colors.green),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/image.png'),fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: FutureBuilder<List<Map<String,dynamic>>>(
            future: getLeaderboard(),
            builder: (context,snapshot){
              if (snapshot.connectionState==ConnectionState.waiting){
                return Center(child: CircularProgressIndicator());
              }
              final data=snapshot.data??[];
              if (data.isEmpty){
                return Center(
                  child: Text('No leaderboard data found.',
                    style: TextStyle(color:Colors.green,fontSize:22),),
                );
              }
              return Stack(
                children: [
                  ListView.builder(
                    padding: EdgeInsets.symmetric(vertical:20),
                    itemCount: data.length,
                    itemBuilder: (ctx,i) {
                      final row=data[i];
                      final score=(row['total_score']??0) is int
                          ? row['total_score'] as int
                          : int.tryParse('${row['total_score']}')??0;
                      final voucher = voucherType(score);
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal:16,vertical:6),
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white70,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('User ID: ${row['user_id']}|Score: $score',
                              style: TextStyle(color: Colors.black,fontSize:16),),
                            Container(
                              padding: EdgeInsets.symmetric(vertical:4,horizontal:8),
                              decoration: BoxDecoration(
                                color: voucher['color'],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(voucher['text'],
                                style: TextStyle(color: Colors.white,fontWeight:FontWeight.bold),),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

