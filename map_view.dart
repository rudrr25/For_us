import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../utils/encryptor.dart';

class MapView extends StatefulWidget{
  @override _MapViewState createState()=>_MapViewState();
}

class _MapViewState extends State<MapView>{
  GoogleMapController? mapController;
  final _db = FirebaseFirestore.instance;
  final e = E();
  Set<Marker> markers={};

  @override
  void initState(){
    super.initState();
    _db.collection('locations').snapshots().listen((s){
      final newMarkers = s.docs.map((d){
        final data = d.data();
        final lat = double.tryParse(e.dec(data['lat']??''))??0;
        final lng = double.tryParse(e.dec(data['lng']??''))??0;
        return Marker(markerId: MarkerId(d.id),position:LatLng(lat,lng));
      }).toSet();
      setState(()=>markers=newMarkers);
    });
  }

  @override
  Widget build(BuildContext c){
    return GoogleMap(
      initialCameraPosition: CameraPosition(target:LatLng(0,0),zoom:2),
      markers: markers,
      onMapCreated:(ctrl)=>mapController=ctrl,
    );
  }
}