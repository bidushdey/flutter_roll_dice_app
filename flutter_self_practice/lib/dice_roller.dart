import 'package:flutter/material.dart';
import 'dart:math';

final randomNumber=Random();

class DiceRoller extends StatefulWidget{

  const DiceRoller({super.key});

@override
State<DiceRoller> createState(){

   return _DiceRollerState();
}

}

class _DiceRollerState extends State<DiceRoller> {

  var rollDiceNumber=2;
  
  void onButtonPress()
   {
      var diceRoll=randomNumber.nextInt(6)+1;
      setState(() {
        rollDiceNumber=diceRoll;
        
      });
       
   }


  @override
  Widget build(BuildContext context) {

    return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset("assets/images/dice-$rollDiceNumber.png",width: 150),
               SizedBox(height: 10),
                TextButton(
                  style: TextButton.styleFrom(
                    // padding: EdgeInsets.only(
                    //   top: 20
                    // ),
                     foregroundColor: Colors.white,
                     textStyle: TextStyle(
                      fontSize: 20
                     )
                  ),
                  onPressed: onButtonPress, 
                  child: Text("Roll Dice"))
              ]
            );
    
  }

}
