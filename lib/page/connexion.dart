import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meriane_app/color.dart' show Couleur;
import 'package:group_button/group_button.dart';
import 'package:meriane_app/page/inscription.dart';

class Connexion extends StatefulWidget {
  const Connexion({super.key});

  @override
  State<Connexion> createState() => _ConnexionState();
}

class _ConnexionState extends State<Connexion> {
  bool active = false;
  bool see = false;
  void initState() {
    super.initState();
    see = true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Align(
                  child: Image.asset("asset/img/ahimee_pt.png", height: 150),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.1,
                ),
                Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 25, top: 120),
                    child: Text(
                      "Connexion",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
        
            Align(
              alignment: AlignmentGeometry.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 25),
                child: Text(
                  "Adresse e-mail",
                  style: TextStyle(fontSize: 15, color: Couleur().textLog),
                ),
              ),
            ),
            SizedBox(height: 10),
            Container(
              width: MediaQuery.of(context).size.width * 0.86,
              height: 45,
              child: TextField(
                textAlignVertical: TextAlignVertical.top,
                decoration: InputDecoration(
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: CircleAvatar(
                      backgroundColor: Colors.transparent,
                      child: SvgPicture.asset(
                        "asset/svg/userCard.svg",
                        color: Colors.white,
                      ),
                    ),
                  ),
                  filled: true,
                  fillColor: Couleur().champ,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
        
            SizedBox(height: 15),
        
            Align(
              alignment: AlignmentGeometry.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 25),
                child: Text(
                  "Mot de passe",
                  style: TextStyle(fontSize: 15, color: Couleur().textLog),
                ),
              ),
            ),
            SizedBox(height: 10),
            Container(
              width: MediaQuery.of(context).size.width * 0.86,
              height: 45,
              child: TextField(
                textAlignVertical: TextAlignVertical.top,
                obscureText: see,
                decoration: InputDecoration(
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        see = !see;
                      });
                    },
                    icon: see
                        ? Icon(Icons.visibility_off)
                        : Icon(Icons.visibility),
                  ),
                  prefixIcon: SizedBox(
                    height: 10,
                    width: 10,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: CircleAvatar(
                        backgroundColor: Colors.transparent,
                        child: SvgPicture.asset(
                          "asset/svg/lock.svg",
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  filled: true,
                  fillColor: Couleur().champ,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                right: 16
              ),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: (){}, 
                  child: Text(
                    "Mot de passe oublié ?",
                    style: TextStyle(
                      fontSize: 13,
                      color: Couleur().textLog
                    ),
                  )) ,
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              height: 42,
              width: MediaQuery.of(context).size.width * 0.9,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Couleur().principal,
                ),
                onPressed: () {},
                child: Text(
                  "Connexion",
                  style: TextStyle(fontSize: 15, color: Colors.black),
                ),
              ),
            ),
            SizedBox(height: 20),
            Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.3,
                      child: Divider(color: Colors.white38),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 4.5),
                  child: Align(child: Text("Ou continuer avec")),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.3,
                      child: Divider(color: Colors.white38),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            SizedBox(
              height: 42,
              width: MediaQuery.of(context).size.width * 0.9,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(color: Colors.white),
                  ),
                  backgroundColor: Colors.transparent,
                ),
                onPressed: () {},
                child: Wrap(
                  children: [
                    SvgPicture.asset(
                      "asset/svg/google.svg",
                      color: Colors.white,
                    ),
                    Text(
                      "   Google",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Vous n'avez pas de compte ?",
                  style: TextStyle(color: Couleur().textLog),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context){
                      return Inscription();
                    }));
                  },
                  child: Text(
                    "Inscrivez-vous",
                    style: TextStyle(color: Couleur().principal),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
