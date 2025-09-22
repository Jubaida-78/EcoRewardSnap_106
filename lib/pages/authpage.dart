import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'welcomepage.dart';
class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final emailController=TextEditingController();
  final passwordController=TextEditingController();
  Future<void>signIn()async{
    try{
      final response=await Supabase.instance.client.auth.signInWithPassword(
        email:emailController.text.trim(),
        password:passwordController.text.trim(),
      );
      if (response.user!=null){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>WelcomePage()),);
      }else{
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Invalid email or password")),);
      }
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error:$e")),);
    }
  }
  Future<void>signUp()async{
    try{
      final response=await Supabase.instance.client.auth.signUp(
        email:emailController.text.trim(),
        password:passwordController.text.trim(),);
      if (response.user!=null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Account created,please log in")),);
      }
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/logo.jpg',fit: BoxFit.fill),
          ),
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: Center(
              child: Text("User Authentication",
                style: TextStyle(color: Colors.white,fontSize: 28,fontWeight: FontWeight.bold,),
              ),
            ),
          ),
          Column(
            children: [
              Expanded(flex: 1,child: SizedBox(height:10)),
              Expanded(
                flex: 5,
                child: Container(
                  padding: EdgeInsets.all(10),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height:10),
                      TextField(
                        controller: emailController,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),

                      SizedBox(height:10),
                      TextField(
                        controller: passwordController,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),

                      SizedBox(height:30),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          minimumSize: Size(200,50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),),
                        ),
                        onPressed: signIn,
                        child: Text('Sign In'),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't have an account?"),
                          TextButton(
                            onPressed: signUp,
                            child: Text('Sign Up',style: TextStyle(color: Colors.green),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
