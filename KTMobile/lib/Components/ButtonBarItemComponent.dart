import 'package:flutter/material.dart';

import '../Utils.dart';

class ButtonBarItemComponent extends StatelessWidget{

  void buttonBarItemClick(int index){
    if(Utils.selectIndex == index){
      return;
    }
    Utils.selectIndex = index;
    BuildContext context = Utils.navigatorKey.currentContext!;
    if(index == 0){
      Navigator.pushNamed(context, '/');
    }
    if(index == 1){
      Navigator.pushNamed(context, '/student');
    }
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return BottomNavigationBar(
        onTap: (value) {
          return buttonBarItemClick(value);
        },
        currentIndex: Utils.selectIndex,
        selectedItemColor: Colors.orange,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.add_card),label: "Student"),
          // BottomNavigationBarItem(icon: Icon(Icons.chat),label: "Chat"),
        ]);
  }

}