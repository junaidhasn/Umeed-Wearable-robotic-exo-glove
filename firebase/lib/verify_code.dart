import 'package:flutter/material.dart';

class VerifyCodesScreen extends StatefulWidget {
  final String VerificationId;
  const VerifyCodesScreen({Key? key,required this.VerificationId}) : super(key: key);

  @override
  State<VerifyCodesScreen> createState() => _VerifyCodesScreenState();
}

class _VerifyCodesScreenState extends State<VerifyCodesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Verify'),
      ),
      body: Column(
        children: [],
      ),
    );
  }
}
