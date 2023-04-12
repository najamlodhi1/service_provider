import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:service_provider/HomeScreen.dart';
import 'package:service_provider/main.dart';
import 'package:service_provider/splash.dart';

class DecideScreen extends StatefulWidget {
  const DecideScreen({Key key}) : super(key: key);

  @override
  State<DecideScreen> createState() => _DecideScreenState();
}

class _DecideScreenState extends State<DecideScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: StreamBuilder(
            stream: FirebaseAuth.instance.authStateChanges(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                    child: CircularProgressIndicator(
                  color: Colors.amber,
                ));
              } else if (snapshot.hasError) {
                return const Center(
                  child: Text("Something went wrong!"),
                );
              } else if (snapshot.hasData) {
                return HomePage();
              } else {
                return SplashPage();
              }
            }));
  }
}
