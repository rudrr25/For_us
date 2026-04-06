class Loc{
  final String lat,lng;
  final double bat,speed;
  final DateTime ts;
  Loc({required this.lat,required this.lng,required this.bat,required this.speed,required this.ts});
  Map<String,dynamic> m()=>{'lat':lat,'lng':lng,'bat':bat,'speed':speed,'ts':ts.toIso8601String()};
}