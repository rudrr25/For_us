import 'package:encrypt/encrypt.dart';

class E{
  final _k = Key.fromLength(32);
  final _iv = IV.fromLength(16);
  String enc(String t) => Encrypter(AES(_k)).encrypt(t, iv: _iv).base64;
  String dec(String t) => Encrypter(AES(_k)).decrypt(Encrypted.fromBase64(t), iv: _iv);
}