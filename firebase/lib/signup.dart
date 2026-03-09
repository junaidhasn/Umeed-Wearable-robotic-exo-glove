import 'package:firebase/login.dart';
import 'package:firebase/utils/utils.dart';
import 'package:firebase/widgets/round_button.dart';
import 'package:firebase/widgets/round_button_1.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';


class signup extends StatefulWidget {
  const signup({Key? key}) : super(key: key);

  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {
  bool loading = false;
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber,

        title: const Text('SignUp',style: TextStyle(fontSize: 22)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            Form(
                key: _formKey ,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Image(
                            height: 200,
                            width: 200,
                            image: AssetImage('assets/three.png'))
                      ],
                    ),
                    TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      controller: emailController ,

                      decoration: InputDecoration(
                        hintText: 'Email',
                        prefixIcon: Icon(Icons.alternate_email),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                          BorderSide(width: 3, color: Colors.amber), //<-- SEE HERE
                          borderRadius: BorderRadius.circular(50.0),
                        ),
                      ),
                      validator: (value){
                        if (value!.isEmpty){
                          return 'Enter Email';
                        }
                        return null;
                      },


                    ),


                    const SizedBox(height: 20,),

                    TextFormField(

                      controller: passwordController ,
                      obscureText: true,

                      decoration: InputDecoration(
                        hintText: 'Password',
                        prefixIcon: Icon(Icons.lock_open),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                          BorderSide(width: 3, color: Colors.amber), //<-- SEE HERE
                          borderRadius: BorderRadius.circular(50.0),
                        ),
                      ),

                      validator: (value){
                        if (value!.isEmpty){
                          return 'Enter Password';
                        }
                        return null;
                      },


                    ),
                  ],
                )
            ),
            const SizedBox(height: 50,),

            RoundButton1(
              title: 'SignUp',
              loading:loading,
              onTap: () { if (_formKey.currentState!.validate()){
                setState(() {
                  loading = true;
                });
                _auth.createUserWithEmailAndPassword(email: emailController.text.toString(),
                    password: passwordController.text.toString()).then((value) {
                  setState(() {
                    loading = false;
                  });

                }).onError((error, stackTrace) {

                  Utils().toastMessage(error.toString());
                  setState(() {
                    loading = false;
                  });


                });
              }
              },

            ),

            const SizedBox(height:5,),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Already Have an Account ?',style: TextStyle(fontSize: 17, color: Colors.grey),
                ),
                TextButton(onPressed:(){Navigator.push(context,
                    MaterialPageRoute(
                        builder: (context)=>login())
                );
                  }, child: const Text('Login', style: TextStyle(fontSize: 17, color: Colors.amber))),

              ],
            )

          ],
        ),
      ),
    );
  }
}
