class MessageModel {
  String? msg;
  int? sendId; // 0 => User , 1 => Bot
  String? sendAt;

  MessageModel({required this.msg, required this.sendId, required this.sendAt});
}