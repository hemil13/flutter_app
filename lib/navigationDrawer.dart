import "package:flutter/material.dart";
import "package:flutter_app/signup.dart";
import "package:fluttertoast/fluttertoast.dart";

class NavigationMain extends StatefulWidget{
  @override
  NavigationApp createState() => NavigationApp();
}

class NavigationApp extends State<NavigationMain>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home : Scaffold(
        appBar: AppBar(
          title: Text("Navigation Drawer"),
          backgroundColor: Colors.amber.shade100,
        ),

        drawer: Drawer(
          child: new ListView(
            children: [
              UserAccountsDrawerHeader(
                accountName: Text("Demo"), 
                accountEmail: Text("demo@gmail.com"),
                currentAccountPicture: Icon(Icons.verified_user),
              ),
              ListTile(
                title: Text("Home"),
                subtitle: Text("Home subtitle"),
                hoverColor: Colors.blueAccent.shade200,
                leading: Icon(Icons.home),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  printMessage("home");
                },
                onLongPress: () {
                  Fluttertoast.showToast(
                    msg: "Home",
                    toastLength: Toast.LENGTH_SHORT,
                    backgroundColor: Colors.blueGrey.shade200,
                    textColor: Colors.black,
                    fontSize: 16.0,
                    timeInSecForIosWeb: 5,
                    gravity: ToastGravity.CENTER,
                  );
                },
              ),



              ListTile(
                title: Text("Profile"),
                leading: Icon(Icons.account_circle),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  printMessage("Profile");
                },
              ),




              ListTile(
                title: Text("Orders"),
                leading: Icon(Icons.indeterminate_check_box),
                trailing: Icon(Icons.arrow_forward_ios),
                 onTap: () {
                  printMessage("Orders");
                },
              ),

              

                ListTile(
                  title: Text("Settings"),
                  leading: Icon(Icons.settings),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    printMessage("Settings");
                  },
                ),




                ListTile(
                    title: Text("Logout"),
                    leading: Icon(Icons.logout),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      printMessage("Logout");
                      Navigator.push(context, MaterialPageRoute(builder: (_)=> SignupState()));
                    },
                  ),



            ],
          ),
        ),
      )
    );
  }


  printMessage(String message){
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      backgroundColor: Colors.blueGrey.shade200,
      textColor: Colors.black,
      gravity: ToastGravity.CENTER
    );
  }
}