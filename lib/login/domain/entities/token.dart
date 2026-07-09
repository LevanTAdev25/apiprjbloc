import 'package:hive/hive.dart';
part 'token.g.dart';

@HiveType(typeId: 0)
class Token {
  @HiveField(0)
  String token;
  @HiveField(1)
  int status;
  Token({required this.token, required this.status});
  static Token fromJson(Map<String, dynamic> json) {
    final result = Token(token: json['token'], status: json['status']);
    return result;
  }
}
