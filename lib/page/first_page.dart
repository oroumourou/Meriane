import 'package:flutter/material.dart';
import 'package:meriane_app/color.dart';
import 'package:meriane_app/page/inscription.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: Container(
              color: Colors.white,
            ),
          ),
          Center(child: Image(image: AssetImage("asset/img/img.png"))),
          Column(
            children: [
              SizedBox(
            height: MediaQuery.of(context).size.height * 0.88,
          ),
          Align(
            child: SizedBox(
              height: 45,
              width: MediaQuery.of(context).size.width * 0.8,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Couleur().principal
                ),
                onPressed: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context){
                    return Inscription();
                  }));
                }, 
                child: Text("Wcézc",style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Colors.black),)),
            ),
          )
            ],
          ),
          
          
        ],
      ),
    );
  }
}