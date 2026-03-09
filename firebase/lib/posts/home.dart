import 'package:firebase/automove.dart';
import 'package:firebase/login.dart';
import 'package:firebase/twohand.dart';
import 'package:firebase/utils/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';



class home extends StatefulWidget {
  const home({Key? key}) : super(key: key);

  @override
  State<home> createState() => _home();
}
class _home extends State<home>

{
final auth = FirebaseAuth.instance;



  // This widget
//
//
//
// is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
            appBar: AppBar(title: Text('Home'),
            backgroundColor: Color(0xff19A7CE),
              // For logout purpose
              actions:
              [IconButton(onPressed: (){
                auth.signOut().then((value) {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> login()));
                }).onError((error, stackTrace) {
                  Utils().toastMessage(error.toString());
                });
              },
                  icon: Icon(Icons.logout_outlined),),],
            ),

            body: SafeArea(
              child: Column(
                children: [
                  const SizedBox(
                    height: 5,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: const [
                      Text(
                        'Hi, Welcome To Umeed!',
                        style: TextStyle(fontSize: 17, color:Color(0xff146C94),fontFamily: 'MMM'),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Image(
                          height: 300,
                          width: 300,
                          image: AssetImage('assets/four.png'))
                    ],
                  ),
                  SizedBox(height: 60),
                  InkWell(
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => twohand()));
                    },

                    child: Container(
                      height: 50,
                      width: 300,
                      decoration: BoxDecoration(
                          color:Color(0xff19A7CE),
                          borderRadius: BorderRadius.circular(10)),
                      child: const Center(
                          child: Text('2X Hand',
                              style: TextStyle(color: Colors.white,fontFamily: 'Fonteb',fontSize: 16))),
                    ),
                  ),
                  SizedBox(height: 10),

                  InkWell(
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => automove()));
                    },
                    child: Container(
                      height: 50,
                      width: 300,
                      decoration: BoxDecoration(
                          color:Color(0xff19A7CE),
                          borderRadius: BorderRadius.circular(10)),
                      child: const Center(
                          child: Text('Auto Move',
                              style: TextStyle(color: Colors.white,fontFamily: 'Fonteb',fontSize: 16))),
                    ),
                  ),
                ],
              ),
            )));
  }
}
