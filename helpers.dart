import 'package:battery_plus/battery_plus.dart';

Future<double> getBatteryLevel() async{
  final battery = Battery();
  return (await battery.batteryLevel).toDouble();
}