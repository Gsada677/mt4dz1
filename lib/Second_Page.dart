import 'dart:math';
import 'package:dz1/TherdPage.dart';
import 'package:dz1/main.dart';
import 'package:flutter/material.dart';

class SecondPage extends StatefulWidget {
  @override
  _SecondPageState createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  List<String>photos=['ad.jpg','add.jpg','addd.jpg','adddd.jpg','addddd.jpg','adddddd.jpg'];
  String ran(){
    return photos[Random().nextInt(photos.length)];
  }
      PageController _controller=PageController();
  int _currentPage=0;
  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      int next=_controller.page!.round();
      if(_currentPage!=next){
        setState(() {
          _currentPage=next;
        });
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
backgroundColor: Colors.black,
      body: Column(
        children: [

         SizedBox(height: 250,child: PageView(
  controller: _controller,

  children: [
    
    banner(),
    banner(),
    banner(),
    banner(),
    banner(),
    banner(),
    banner(),
  ]
         ),
        
         ),
 
 Row(
mainAxisAlignment: MainAxisAlignment.center,
  children: List.generate(6, (index){

    return AnimatedContainer(duration: Duration(milliseconds: 300),
    margin: EdgeInsets.symmetric(horizontal: 4),
    width: _currentPage==index?10:10,height: 10,
  
    decoration: BoxDecoration(color:_currentPage==index?Colors.deepOrangeAccent:Colors.grey,
    shape: BoxShape.circle),);
  }),
 ),
  SizedBox(height: 10,),
      
 Expanded(child: Productspage2(tittle: 'наушники Beats by Dre', desc: 'анкеты', price: '400000W', desc2: 'описание ', desc3: 'бла бла бла бла бла бла бла бла бла бла бла бла бла блабla бla бla бla бla бla блabla бla бla бla бla бla блabla бla بla بla بla بla بla',)),
        SizedBox(height: 7),
        Text('Продавец', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Colors.white),),
        SizedBox(height: 7,),
        Container(
          height: 100,
          width: 600,
        
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: Color(0xFF121212),
              
            borderRadius: BorderRadius.circular(8),
          ),
          child: 
        
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
CircleAvatar(
  radius: 65,
  backgroundImage: AssetImage('assets/mark1.jpg'),
),
Column(
  children: [
SizedBox(width: 12,),
Text('Иванов Иван', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),),
  ]
),

Row(
  mainAxisAlignment: MainAxisAlignment.start,
  children: [


Icon(Icons.star, color: Colors.deepOrangeAccent,),
Text('oтзывы', style: TextStyle(fontSize: 14, color: Colors.white),),
SizedBox(width: 8,),  
Text('(20)', style: TextStyle(fontSize: 14, color: Colors.white),),
SizedBox(width: 200,),
Icon(Icons.arrow_forward, color: Colors.white,),
        ],
        )
        ]
      )
        ),
SizedBox(height: 40,width: double.infinity,child: 
FloatingActionButton(onPressed: (){},child: Text('связаться с продавцом',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,),),backgroundColor: Colors.deepOrangeAccent,

),
),
SizedBox(height: 20,width: 400,child: FloatingActionButton(onPressed: (){},child: Text('пожаловаться',style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold,),),backgroundColor: Color(0xFF121212),))

        ]
      
      )
    );
    
  }
  Widget banner( ){

return Container(child: 
  Image(image: AssetImage('assets/${ran()}'),)

) ;


    
  }
 
}