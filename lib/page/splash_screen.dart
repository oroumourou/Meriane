import 'package:flutter/material.dart';
import 'package:meriane_app/page/inscription.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Inscription()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: 
      Stack(
        children: [
          SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: Container(
              color: Colors.white,
            ),
          ),
          Center(child: Image(image: AssetImage("asset/img/img.png"))),
          //Image.asset("asset/img/img.png"),
          
        ],
      ),
    );
  }
}
