import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Utils.dart';

class AppBarComponent extends StatelessWidget implements PreferredSizeWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return AppBar(
      backgroundColor: Colors.green,
      title: Text("Home", style: TextStyle(color: Colors.white)),
      actions: [
        Text("hello ${Utils.userName}", style: TextStyle(color: Colors.white, fontSize: 20)),
        SizedBox(width: 20,)
      ],

    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  
}