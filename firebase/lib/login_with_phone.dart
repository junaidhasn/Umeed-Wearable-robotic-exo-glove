import 'package:firebase/utils/utils.dart';
import 'package:firebase/verify_code.dart';
import 'package:firebase/widgets/round_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase/login_with_phone.dart';
class LoginWithPhone extends StatefulWidget {
  const LoginWithPhone({Key? key}) : super(key: key);

  @override
  State<LoginWithPhone> createState() => _LoginWithPhoneState();
}

class _LoginWithPhoneState extends State<LoginWithPhone> {

  bool loading = false;
  final PhoneNumberController = TextEditingController();
  final auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login With Phone'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(


          children: [SizedBox(height: 80),
            TextFormField(
              controller: PhoneNumberController,
              decoration: InputDecoration(
                hintText: '+92 12 345678'
              ),
            ),
          SizedBox(height: 80),
            RoundButton(title: 'Login', onTap: (){
              auth.verifyPhoneNumber(
                phoneNumber: PhoneNumberController.text,
                  verificationCompleted: (_){

              },
                  verificationFailed: (e){
                  Utils().toastMessage(e.toString());
                  },

                  codeSent: (String verificationId , int? token){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> VerifyCodesScreen(VerificationId:verificationId)));
                  },
                  codeAutoRetrievalTimeout: (e){
                    Utils().toastMessage(e.toString());
                  });

            })

          ],

        ),
      ),
    );
  }
}
