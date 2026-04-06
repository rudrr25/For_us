import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/message.dart';
import '../utils/encryptor.dart';
import 'package:uuid/uuid.dart';
import 'package:audioplayers/audioplayers.dart';

class ChatPage extends StatefulWidget{
  @override _ChatPageState createState()=>_ChatPageState();
}

class _ChatPageState extends State<ChatPage>{
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;
  final e = E();
  final _ctrl = TextEditingController();
  final uuid = Uuid();
  final player = AudioPlayer();

  sendMsg(String txt){
    if(txt.isEmpty) return;
    final m = Msg(from:_auth.currentUser!.uid,to:'partner_id',txt:e.enc(txt),ts:DateTime.now());
    _db.collection('messages').doc(uuid.v4()).set(m.m());
    _ctrl.clear();
  }

  playVoice(String url) async{
    await player.play(UrlSource(url));
  }

  @override
  Widget build(BuildContext c){
    return Column(children:[
      Expanded(child:StreamBuilder(
        stream:_db.collection('messages').orderBy('ts').snapshots(),
        builder:(context,snapshot){
          if(!snapshot.hasData) return Center(child:CircularProgressIndicator());
          final docs = snapshot.data!.docs;
          return ListView(
            children: docs.map<Widget>((d){
              final data = d.data();
              final txt = e.dec(data['txt']??'');
              return ListTile(title:Text(txt));
            }).toList(),
          );
        },
      )),
      Row(children:[
        Expanded(child: TextField(controller:_ctrl,decoration:InputDecoration(hintText:'Message'))),
        IconButton(onPressed:()=>sendMsg(_ctrl.text),icon:Icon(Icons.send))
      ])
    ]);
  }
}