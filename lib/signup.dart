import "package:flutter/material.dart";
import 'package:fluttertoast/fluttertoast.dart';

class SignupState extends StatefulWidget{
  SignupApp createState() => SignupApp();
}

class SignupApp extends State<SignupState>{

  GlobalKey<FormState> formKey = new GlobalKey();

  String emailPattern = "\^[a-zA-Z0-9._%+-]+@[a-zA-Z.-]+\.[a-zA-Z]{2,4}\$";

  late String sName,sEmail, sContact, sPassword, sConfirmPassword;

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("Signup Page"),
        backgroundColor: Colors.deepOrange.shade200
      ),
      body: Container(
        color: Colors.blue.shade100,
        child: Center(
           child: Column(
              children: [
                  // SizedBox(height: 50.0),
                  // Image.asset(
                  //   'asset/icons/app_icon.png',
                  //   height: 300.0,
                  //   width: 300.0,
                  // ),

                Form(
                  key: formKey,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7.0)
                            ),
                            labelText: 'Full Name',
                            hintText: "Enter your Full Name"
                          ),
                          validator: (value) {
                            if(value!.isEmpty){
                              return "Full Name Required";
                            }
                          },
                          onSaved: (newValue) {
                            sName = newValue!;
                          },
                        ),
                      ),




                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: TextFormField(
                          keyboardType: TextInputType.emailAddress,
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
                          onSaved: (newValue) {
                            sEmail = newValue!;
                          },
                        ),
                      ),






                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: TextFormField(
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7.0)
                            ),
                            labelText: 'Contact Number',
                            hintText: "Enter your Contact Number"
                          ),
                          validator: (value) {
                            if(value!.isEmpty){
                              return "Contact Number Required";
                            }
                            else if(value.length != 10){
                              return "Invalid Contact Number";
                            }
                          },
                          onSaved: (newValue) {
                            sContact = newValue!;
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
                         onSaved: (newValue) {
                           sPassword = newValue!;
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
                            labelText: 'Confirm Password',
                            hintText: "Enter your confirm password"
                          ),
                         validator: (value) {
                           if(value!.isEmpty){
                              return "Confirm Password is Required";
                            }
                            // else if(!RegExp(emailPattern).hasMatch(value)){
                            //   return "Invalid Email ID";
                            // }

                            // else if(){
                            //   return "Minimum 8 characters required";
                            // }
                         },

                         onSaved: (value) {
                           sConfirmPassword = value!;
                         },
                        ),
                      ),





                      
                      ElevatedButton(
                        onPressed: () {
                          if(formKey.currentState!.validate()){
                              formKey.currentState!.save();

                              if(sPassword != sConfirmPassword){
                                Fluttertoast.showToast(
                                  msg: "Password Does Not Match",
                                  toastLength: Toast.LENGTH_LONG,
                                  timeInSecForIosWeb: 5, 
                                  gravity: ToastGravity.CENTER,
                                );
                              }
                              else{
                                print("Full Name : $sName");
                                print("Email ID : $sEmail");
                                print("Contact : $sContact");
                                print("Password : $sPassword");
                                Fluttertoast.showToast(
                                  msg: "Signup Successful, Name = $sName Email = $sEmail Contact = $sContact Password = $sPassword",
                                  toastLength: Toast.LENGTH_LONG,
                                  timeInSecForIosWeb: 5, 
                                  gravity: ToastGravity.CENTER,
                                );
                              }
                            // Navigator.push(context, MaterialPageRoute(builder: (_)=>SignupState()));
                          }
                        },
                        child: Text('Signup'),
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