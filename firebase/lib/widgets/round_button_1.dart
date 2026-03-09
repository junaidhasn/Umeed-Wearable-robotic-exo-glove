import 'package:flutter/material.dart';

class RoundButton1  extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final bool loading;
  const RoundButton1 ({Key? key, required this.title,required this.onTap,
    this.loading=false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: onTap,

      child: Container(
        height: 50,

        decoration: BoxDecoration(

            color: Colors.amber,
            borderRadius: BorderRadius.circular(10)
        ),
        child: Center(child: loading ?  CircularProgressIndicator(strokeWidth: 5,color : Colors.white):
        Text(title,style: TextStyle(color: Colors.white,fontSize: 16,fontFamily: 'Fonteb'),),),
      ),
    );


  }
}
