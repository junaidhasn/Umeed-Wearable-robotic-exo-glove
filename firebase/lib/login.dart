import 'package:firebase/login_with_phone.dart';
import 'package:firebase/posts/home.dart';
import 'package:firebase/signup.dart';
import 'package:firebase/utils/utils.dart';
import 'package:firebase/widgets/round_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';


class login extends StatefulWidget {
  const login({Key? key}) : super(key: key);

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  bool loading  = false;
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _auth = FirebaseAuth.instance;

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }



  void login(){
    setState(() {
      loading=true;
    });
    _auth.signInWithEmailAndPassword(email: emailController.text.toString(), password: passwordController.text.toString()).then((value) {
      Utils().toastMessage(value.user!.email.toString());

      Navigator.push(context, MaterialPageRoute(builder: (context)=>home())
      );
      setState(() {
        loading=false;
      });

    }).onError((error, stackTrace) {
      debugPrint(error.toString());
Utils().toastMessage(error.toString());
      setState(() {
        loading=false;
      });
    });

  }



  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: ()async{
        SystemNavigator.pop();
        return true;
      },
      child: Scaffold(
        appBar: AppBar(backgroundColor: Colors.deepOrange,
          automaticallyImplyLeading: false,
          title: Text('Login', style: TextStyle(fontSize: 22),),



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
                            image: AssetImage('assets/two.png'))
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
                      BorderSide(width: 3, color: Colors.deepOrange), //<-- SEE HERE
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


                    SizedBox(height: 20,),

                    TextFormField(

                      controller: passwordController ,
                      obscureText: true,

                        decoration: InputDecoration(
                            hintText: 'Password',
                            prefixIcon: Icon(Icons.lock_open),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                          BorderSide(width: 3, color: Colors.deepOrange), //<-- SEE HERE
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
              SizedBox(height: 50,),

              RoundButton(

                title: 'Login',
                loading: loading,
                onTap: () { if (_formKey.currentState!.validate()){
                  login();
                }

                },

              ),

              SizedBox(height:5,),
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Dont Have an Account ?', style: TextStyle(fontSize: 17, color: Colors.grey,),),
                  TextButton(onPressed:(){
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context)=>signup())
                    );
                  }, child: Text('SingUp', style: TextStyle(fontSize: 17, color: Colors.deepOrange),))
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}
