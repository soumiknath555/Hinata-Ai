
import 'dart:math';

import 'package:flutter/material.dart';

class AppConstant {
  static final List<Map<String , dynamic>> defaultQuestion =[

    {
      "title" : "Most Popular",
      "question" : [
        {
          "icons" : Icons.ac_unit,
          "color" : Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques" : "What is Ai ?"
        },
        {
          "icons" : Icons.face,
          "color" : Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques" : "Tell me a joke !!"
        },
        {
          "icons" : Icons.account_tree_sharp,
          "color" : Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques" : "Explain me concept of Machine Learning !!"
        },
        {
          "icons" : Icons.cloudy_snowing,
          "color" : Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques" : "How dose climate change work ?"
        },
      ]

    },
    {
      "title" : "Trending",
      "question" : [
        {
          "icons" : Icons.monitor_heart_sharp,
          "color" : Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques" : "What is meaning of life ?"
        },
        {
          "icons" : Icons.face,
          "color" : Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques" : "What is Ai ?"
        },
      ]
    },
    {
      "title" : "Instagram",
      "question" : [
        {
          "icons" : Icons.social_distance,
          "color" : Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques" : "who is most followed on insta ?"
        },
     ],
    },

  ];
}