import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:stress_rant/feature/chat/screens/change_chat_screens.dart';
import 'package:stress_rant/feature/chat/screens/change_search.dart';
import 'package:stress_rant/feature/explore/screens/change_explore_screens.dart';
import 'package:stress_rant/feature/home/screens/change_home_screens.dart';
import 'package:stress_rant/feature/post/screens/change_post_screens.dart';
import 'package:stress_rant/feature/profile/screens/change_profile_screens.dart';

import '../../../core/utils/size_config.dart';


double animatedPositionedLeftValue(int currentIndex) {
  double totalWidth = AppSizes.screenWidth - (AppSizes.blockSizeHorizontal * 5); // Adjusting for padding
  double buttonWidth = totalWidth / 5; // 5 buttons in total
  return (currentIndex * buttonWidth) + (buttonWidth / 1.8) - (AppSizes.blockSizeHorizontal * 5); // Centering the indicator
}


List<Widget> screens = [
  ChangeHomeScreens(),
  ChangeExploreScreens(),
  ChangePostScreens(),
  ChangeChatScreens(),
  ChangeProfileScreens(),
];



