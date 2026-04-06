import 'package:cloud_firestore/cloud_firestore.dart';

class SOSAlert{
  static sendAlert(String uid){
    FirebaseFirestore.instance.collection('sos_alerts').add({
      'uid':uid,
      'ts':DateTime.now().toIso8601String()
    });
    // trigger push notification/alarm via Firebase
  }
}