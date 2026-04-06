class Msg{
  final String from,to,txt;
  final DateTime ts;
  Msg({required this.from,required this.to,required this.txt,required this.ts});
  Map<String,dynamic> m()=>{'from':from,'to':to,'txt':txt,'ts':ts.toIso8601String()};
}