import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_app/login.dart";

class SplashApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: SplashMain(),
      debugShowCheckedModeBanner : false,
    );
  }
}

class SplashMain extends StatefulWidget{
  SplashDemo createState() => SplashDemo();
}




class SplashDemo extends State<SplashMain>{

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    startTimer();
  }


  Future<Timer> startTimer() async{
    return new Timer(Duration(seconds: 3), (){
      Navigator.push(context, MaterialPageRoute(builder: (_)=> LoginState()));
    });
  }




  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Container(
        color: Colors.deepOrange.shade50,
        child: Center(
          child: Image.asset("asset/icons/app_icon.png", height: 300.0, width: 300.0,),
        )
      ),
    );
  }
}