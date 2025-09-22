import 'package:chat_bot/ui/chat_page.dart';
import 'package:chat_bot/utils/app_constant.dart';
import 'package:chat_bot/utils/utils_helper.dart';
import 'package:flutter/material.dart';

class InitialPage extends StatefulWidget {
  @override
  State<InitialPage> createState() => _InitialPageState();
}

class _InitialPageState extends State<InitialPage> {
  int selectedIndex = 0;

  TextEditingController queryController = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.MAIN_BLACK,
        body: Padding(
          padding: const EdgeInsets.all(11.0),
          child: Column(
            children: [
              Row(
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
                            fontWeight: FontWeight.w900,
                            color: Colors.amber,
                          ),
                        ),
                      ],
                    ),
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
              SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.message, color: Colors.white, size: 16),
                      SizedBox(width: 5),
                      Text(
                        "New Chat",
                        style: SNTextStyle16(color: Colors.white38),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.SECONDARY_BLACK,
                        ),
                        child: Icon(
                          Icons.history,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      SizedBox(width: 5),
                      Text(
                        "History",
                        style: SNTextStyle16(color: Colors.white38),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 14),
              TextField(
                controller: queryController,
                enableSuggestions: true,
                onEditingComplete: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ChatPage(query: queryController.text)));
                },
                onSubmitted: (value){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ChatPage(query: value)));
                },
                maxLines: 7,
                minLines: 7,
                style: SNTextStyle18(color: Colors.white,fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  suffixIcon: Padding(
                    padding: const EdgeInsets.only(right: 11),
                    child: InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => ChatPage(query: queryController.text)));
                        },
                        child: Icon(Icons.send, color: Colors.white)),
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
              SizedBox(height: 14),
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemCount: AppConstant.defaultQuestion.length,
                  itemBuilder: (_, index) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 11),
                      child: InkWell(
                        onTap: (){
                          selectedIndex = index;
                          setState(() {
                            
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(7),
                            border: index == selectedIndex
                                ? Border.all(color: Colors.amber, width: 1.5)
                                : Border.all(width: 0),
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 7),
                              child: Text(AppConstant.defaultQuestion[index]["title"],
                                style: SNTextStyle18(
                                  fontWeight: FontWeight.bold,
                                  color:index == selectedIndex ? Colors.green : Colors.grey,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 14),
              Expanded(
                child: GridView.builder(
                  itemCount: AppConstant.defaultQuestion[selectedIndex]["question"].length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                   // childAspectRatio: 3/4,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemBuilder: (_, index) {
                    Map<String , dynamic> currentItem = AppConstant.defaultQuestion[selectedIndex]["question"][index];
                    return InkWell(
                      onTap: (){
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ChatPage(query: currentItem["ques"])));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.SECONDARY_BLACK,
                          borderRadius: BorderRadius.circular(21),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              SizedBox(
                                height: 50,
                                width: 50,
                                child: Icon(currentItem["icons"],color: currentItem["color"],size: 40,),
                              ),
                              // SizedBox(height: 1,),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 15,left: 15,bottom: 15),
                                  child: Text(currentItem["ques"],
                                    style: SNTextStyle18(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
