import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'Second_Page.dart';
class Productspage2 extends StatelessWidget{
  final String tittle;
  final String desc;
  final String desc2;
  final String desc3;

 final String price;


  Productspage2({
    required this.tittle,required this.desc,
    required this.price,required this.desc2,
    required this.desc3,
  });
  
  @override
  Widget build(BuildContext context) {
    return
    Container(
      
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [

Stack(
  children: [

    
      
  ],
),
SizedBox(height: 8,),
Row(
  children: [
    Flexible(child: Text(tittle, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),maxLines: 1,
    overflow: TextOverflow.visible,
    softWrap: true,),
    ),
    Spacer(),
    SizedBox(height: 8,),
    Text(desc, style: TextStyle(fontSize: 14, color: Colors.deepOrange,),)
    ],
),
SizedBox(width: 8,),
Align(
  child: Align(
    alignment: Alignment.centerLeft,
    child:Flexible(child: Text(price, style: TextStyle(fontSize: 14, color: Colors.white),maxLines: 1,
    overflow: TextOverflow.ellipsis,),
     
      
    ),),
  ),
SizedBox(height: 8,),
Align(
  alignment: Alignment.centerLeft,
  child: Text(desc2, style: TextStyle(fontSize: 14, color: Colors.white),maxLines: 1,
    overflow: TextOverflow.ellipsis,),
),
SizedBox(height: 8,),
Container(
  height: 110,
  width: double.infinity,
  padding: EdgeInsets.all(8),
  decoration: BoxDecoration(
    color: Color(0xFF121212),
    borderRadius: BorderRadius.circular(4),
  ),
  child: Text(desc3, style: TextStyle(fontSize: 14, color: Colors.white),maxLines: 1,
    overflow: TextOverflow.ellipsis,),
),
        ],
      ),
    
    );
  }
  
}