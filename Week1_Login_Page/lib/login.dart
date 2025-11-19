import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:week1_login_page/main.dart';
class LoginScreen extends StatefulWidget{
  @override
  State<LoginScreen> createState() => _loginState();
}

class _loginState extends State<LoginScreen> {
  var email_controller=TextEditingController();
  var pass_controller = TextEditingController();
  bool is_loading=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.purple,
          title: const Text(
            "Login",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ),
      body:
      SingleChildScrollView(
        child: Column(
          children: [
            Container(
                margin: EdgeInsets.only(left: 30,top: 50,bottom: 50),
                child: Text("Login Form",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),)
            ),
            Center(
              child: Container(
                width: 300,
                height: 50,
                child: TextField(
                  controller: email_controller,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                      suffixIcon: Icon(Icons.email_outlined),
                      label: Text("Email : ",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(
                          color: Colors.purple,
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide(
                            color: Colors.purple,
                            width: 2,
                          )
                      )
                  ),
                ),
              ),
            ),
            SizedBox(height: 50,),
            Center(
              child: Container(
                width: 300,
                height: 50,
                child: TextField(
                  controller: pass_controller,
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                      suffixIcon: Icon(Icons.password_outlined),
                      label: Text("Password : ",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(
                          color: Colors.purple,
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide(
                            color: Colors.purple,
                            width: 2,
                          )
                      )
                  ),
                ),
              ),
            ),
            SizedBox(height: 50,),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
            },
                child: Text("Login!",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
            ),
            SizedBox(height: 25,),
            GestureDetector(
              onTap: (){
                // Navigator.push(context,
                //
                // );
              },
              child: Text("Don't have an account? Sign Up",style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.purple, // Change color on hover
                decoration: TextDecoration.underline,

              ),

              ),
            ),
          ],
        ),
      )
      ,
    );
  }
}