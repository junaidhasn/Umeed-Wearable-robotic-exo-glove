import 'package:firebase/login.dart';
import 'package:firebase/utils/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';



class automove extends StatefulWidget {
  const automove({Key? key}) : super(key: key);

  @override
  State<automove> createState() => _home();
}
class _home extends State<automove>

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
            appBar: AppBar(title: Text('Auto Move'),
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
                      height: 100,
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [

                        Image(
                            height: 350,
                            width: 350,
                            image: AssetImage('assets/graph2.gif'))
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'Auto Movement Of Fingers',
                          style: TextStyle(fontSize: 24, color:Color(0xff146C94),fontFamily: 'FontP'),
                        ),
                      ],
                    ),
                  ]
              ),
            )));
  }
}
