import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../tracker/tracker.dart';

class LoginPage extends StatelessWidget {
  final _auth = FirebaseAuth.instance;

  googleSignIn() async {
    final gUser = await GoogleSignIn().signIn();
    if(gUser==null) return;
    final gAuth = await gUser.authentication;
    final cred = GoogleAuthProvider.credential(
      accessToken: gAuth.accessToken,idToken: gAuth.idToken);
    await _auth.signInWithCredential(cred);
  }

  @override
  Widget build(BuildContext c){
    return Scaffold(
      appBar: AppBar(title:Text('For Us by Rudrr')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async{
            await googleSignIn();
            if(_auth.currentUser!=null)
              Navigator.pushReplacement(c,
                  MaterialPageRoute(builder:(_)=>TrackerPage()));
          },
          child:Text('Sign in with Google'),
        ),
      ),
    );
  }
}