import 'package:flutter/material.dart';
import 'package:flutter_app/navigationDrawer.dart';
import 'package:flutter_app/signup.dart';
import 'package:flutter_app/tabDemo.dart';
import 'package:fluttertoast/fluttertoast.dart';

// class LoginApp extends StatelessWidget{
//   const LoginApp({super.key});
  
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp( 
//       home: LoginState(),
//       debugShowCheckedModeBanner : false,
//     );
//   }
// }

class LoginState extends StatefulWidget{

  LoginMain createState() => LoginMain();
}

class LoginMain extends State<LoginState>{


  GlobalKey<FormState> formKey = new GlobalKey();

  String emailPattern = "\^[a-zA-Z0-9._%+-]+@[a-zA-Z.-]+\.[a-zA-Z]{2,4}\$";
  // String emailPattern = r"^[a-zA-Z0-9._%+-]+@[a-zA-Z.-]+\.[a-zA-Z]{2,4}$";

  late String sEmail, sPassword;



  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Login Page",
           style: TextStyle(color: Colors.black, fontSize: 20.0, fontWeight: FontWeight.w700 )
           ),
           backgroundColor: Colors.blueGrey.shade400,
      ),
      body: Container(
        color: Colors.blue.shade100,
        child: Center(
           child: Column(
              children: [
                  SizedBox(height: 50.0),
                  Image.asset(
                    'asset/icons/app_icon.png',
                    height: 300.0,
                    width: 300.0,
                  ),

                Form(
                  key: formKey,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: TextFormField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7.0)
                            ),
                            labelText: 'Email ID',
                            hintText: "Enter your Eamil ID"
                          ),
                          validator: (value) {
                            if(value!.isEmpty){
                              return "Email id Required";
                            }
                            else if(!RegExp(emailPattern).hasMatch(value)){
                              return "Invalid Email ID";
                            }
                          },
                          onSaved: (value) {
                            sEmail = value!;
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: TextFormField(
                          obscureText: true,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7.0)
                            ),
                            labelText: 'Password',
                            hintText: "Enter your password"
                          ),
                         validator: (value) {
                           if(value!.isEmpty){
                              return "Passowrd id Required";
                            }
                            // else if(!RegExp(emailPattern).hasMatch(value)){
                            //   return "Invalid Email ID";
                            // }

                            else if(value!.length < 8){
                              return "Minimum 8 characters required";
                            }
                         },
                         onSaved: (value) {
                           sPassword = value!;
                         },
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if(formKey.currentState!.validate()){
                              formKey.currentState!.save();
                              print("Email ID : $sEmail");
                              print("Password : $sPassword");
                              Fluttertoast.showToast(
                              msg: "Login Successful, Email = $sEmail Password = $sPassword",
                              toastLength: Toast.LENGTH_LONG,
                              timeInSecForIosWeb: 5, 
                              gravity: ToastGravity.CENTER,
                            );
                            // Navigator.push(context, MaterialPageRoute(builder: (_)=>SignupState()));
                            // Navigator.push(context, MaterialPageRoute(builder: (_)=>NavigationMain()));
                            Navigator.push(context, MaterialPageRoute(builder: (_)=>TabApp()));
                          }
                        },
                        child: Text('Login'),
                      ),
                    ],
                  ),
                )
              ],
           ),
        ),
      ),
    );
  }
}

