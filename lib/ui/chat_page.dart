import 'package:chat_bot/models/mesg_models.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../utils/utils_helper.dart';

class ChatPage extends StatefulWidget {
  String query;

  ChatPage({required this.query});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  List<MessageModel> listMsg = [];
  DateFormat dtFormat = DateFormat.Hm();

  @override
  void initState() {
    super.initState();
    listMsg.add(
      MessageModel(
        msg: widget.query,
        sendId: 0,
        sendAt: DateTime
            .now()
            .millisecondsSinceEpoch
            .toString(),
      ),
    );
    listMsg.add(
      MessageModel(
        msg: "This is the response of your given queary , I am a bot. ",
        sendId: 1,
        sendAt: DateTime
            .now()
            .millisecondsSinceEpoch
            .toString(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.MAIN_BLACK,
          body: Column(
            children: [
              Container(
                color: AppColors.SECONDARY_BLACK,
                child: Padding(
                  padding: const EdgeInsets.all(11.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        text: TextSpan(
                          text: "Hinata",
                          style: SNTextStyle22(color: Colors.white),
                          children: [
                            TextSpan(
                              text: "Ai",
                              style: SNTextStyle22(
                                color: Colors.amber,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Row(
                        children: [
                          Image.asset(
                            "assets/images/bot.png",
                            width: 30,
                            height: 30,
                          ),
                          SizedBox(width: 5),
                          Text(
                            "Bot",
                            style: SNTextStyle22(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.SECONDARY_BLACK,
                        ),
                        child: Icon(
                          Icons.account_circle,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  reverse: true,
                  itemCount: listMsg.length,
                  itemBuilder: (_, index) {
                    return listMsg[index].sendId == 0
                        ? userChatBox(listMsg[index])
                        : botChatBox(listMsg[index]);
                  },
                ),
              ),
              TextField(
                //  controller: queryController,
                enableSuggestions: true,
                style: SNTextStyle18(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                decoration: InputDecoration(
                  suffixIcon: Padding(
                    padding: const EdgeInsets.only(right: 11),
                    child: InkWell(
                      onTap: () {},
                      child: Icon(Icons.send, color: Colors.white),
                    ),
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Icon(Icons.mic, color: Colors.white),
                  ),
                  prefixIconConstraints: BoxConstraints(),
                  hintText: "Write a Question !!",
                  hintStyle: SNTextStyle16(color: AppColors.GRAY),
                  filled: true,
                  fillColor: AppColors.SECONDARY_BLACK,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: BorderSide(color: Colors.white, width: 1),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


// right side chat
  Widget userChatBox(MessageModel msgModels) {
    var time = dtFormat.format(DateTime.fromMicrosecondsSinceEpoch(int.parse(msgModels.sendAt!)));

    return Padding(
      padding: const EdgeInsets.all(11.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
           ConstrainedBox(constraints: BoxConstraints(
             maxWidth: MediaQuery.of(context).size.width*0.7
           ),
             child:  IntrinsicWidth(
               child: Container(
                 decoration: BoxDecoration(
                   color: AppColors.SECONDARY_BLACK,
                   borderRadius: BorderRadius.only(
                     topLeft: Radius.circular(21),
                     topRight: Radius.circular(21),
                     bottomLeft: Radius.circular(21),
                   ),
                 ),
                 child: Padding(
                   padding: const EdgeInsets.all(11.0),
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Text(msgModels.msg!, style: SNTextStyle18(color: Colors.green)),
                       Align(
                         alignment: Alignment.centerRight,
                         child: Text(
                           time,
                           style: SNTextStyle12(color: Colors.green),
                         ),
                       ),
                     ],
                   ),
                 ),
               ),
             ),
           
           ),

         
        ],
      ),
    );
  }

// left side chat

  Widget botChatBox(MessageModel msgModels) {
    var time = dtFormat.format(DateTime.fromMicrosecondsSinceEpoch(int.parse(msgModels.sendAt!)));

    return Padding(
      padding: const EdgeInsets.all(11.0),
      child: Row(
        children: [
          Flexible(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.SECONDARY_BLACK,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(21),
                  topRight: Radius.circular(21),
                  bottomRight: Radius.circular(21),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(11.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(msgModels.msg!, style: SNTextStyle18(color: Colors.amber)),
                    Align(
                      alignment: Alignment.centerLeft ,
                      child: Text(
                        time,
                        style: SNTextStyle12(color: Colors.amber),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            width: MediaQuery.of(context).size.width*0.2,
          ),
        ],
      ),
    );
  }


}