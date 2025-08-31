import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:popcorn_view/Screens/HomeScreen.dart';
import 'package:popcorn_view/Screens/LoginScreen.dart';

class LoginStateCheck extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(stream: FirebaseAuth.instance.authStateChanges(), builder:
    (context, snapshot){
      try {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator(),);
        }
        if (snapshot.hasError) {
          return Center(child: Text("System Error Occured !"));
        }
        else {
          if (snapshot.data == null) {
            return Loginscreen();
          }
          else {
           return
               HomeScreen();
          }
        }
      }
      catch(e)
      {
        return
            Center(child: Text('System Error'),);
      }
    });
  }

}
