import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';
import '../utils/encryptor.dart';
import '../models/user_location.dart';
import 'map_view.dart';
import '../chat/chat_page.dart';
import '../sos/sos_alert.dart';
import '../utils/helpers.dart';
import 'geofence.dart';
import 'ai_alerts.dart';

class TrackerPage extends StatefulWidget{
  @override _TrackerPageState createState()=>_TrackerPageState();
}

class _TrackerPageState extends State<TrackerPage>{
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;
  final e = E();

  @override
  void initState(){
    super.initState();
    Geolocator.getPositionStream(
      locationSettings: LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 1
      )
    ).listen((p) async{
      final l = Loc(
        lat:e.enc(p.latitude.toString()),
        lng:e.enc(p.longitude.toString()),
        bat:await getBatteryLevel(),
        speed:p.speed,
        ts:DateTime.now()
      );
      await _db.collection('locations').doc(_auth.currentUser!.uid).set(l.m());
      checkGeoFence(p.latitude,p.longitude);
      checkAIAlerts(p.latitude,p.longitude,p.speed);
    });
  }

  @override
  Widget build(BuildContext c){
    return Scaffold(
      appBar: AppBar(title:Text('For Us - Max Safety & Chat')),
      body: Column(children:[
        Expanded(child: MapView()),
        Container(height:200,child:ChatPage())
      ]),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed:()=>sendSOS(),
            backgroundColor:Colors.red,
            child:Icon(Icons.warning),
          ),
          SizedBox(height:10),
          FloatingActionButton(
            onPressed:()=>replayRoute(),
            backgroundColor:Colors.blue,
            child:Icon(Icons.history),
          )
        ],
      ),
    );
  }

  void sendSOS(){
    SOSAlert.sendAlert(_auth.currentUser!.uid);
  }

  void replayRoute(){
    // Open route history animation
  }
}