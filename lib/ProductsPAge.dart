import 'package:flutter/material.dart';
import 'Second_Page.dart';
class Productspage extends StatelessWidget{
  final String tittle;
  final String desc;
  final String imageUrl;
 final String price;


  Productspage({
    required this.tittle,required this.desc,
    required this.imageUrl,required this.price,
    
  });
  
  @override
  Widget build(BuildContext context) {
    return
    Container(
      
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFF121212),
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

    ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child:Image.network(imageUrl, width: double.infinity, height: 100, fit: BoxFit.cover),
    
    ),
        ElevatedButton(onPressed: (){
          Navigator.push(context,MaterialPageRoute(builder: (_)=>SecondPage()));
        }, child:     Icon(Icons.favorite_border, size: 30, color: Colors.white,),style: ElevatedButton.styleFrom(
          shape: CircleBorder(),
          padding: EdgeInsets.all(12),
          backgroundColor: Color(0xFF121212),
          minimumSize: Size(25, 30)// background color
        ),)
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
    Text(desc, style: TextStyle(fontSize: 14, color: Colors.white),),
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

        ],
      ),
    
    );
  }
  
}