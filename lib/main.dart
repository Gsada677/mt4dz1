

import 'package:dz1/Second_Page.dart';
import 'package:dz1/ProductsPAge.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home:MainApp(),),);
}
 class ProductModel{
  final String tittle;
  final String desc;
  final String imageUrl;
  final String desc2;
  
  ProductModel({
    required this.tittle,required this.desc,
    required this.imageUrl,
    required this.desc2,
  });
}

List<ProductModel> list = [
ProductModel(tittle: 'реклама', desc: 'здесь могла быть ',desc2: 'ваша реклама', imageUrl: 'https://picsum.photos/seed/item1/200/140'),
ProductModel(tittle: 'реклама', desc: 'здесь могла быть ', desc2: 'ваша реклама', imageUrl: 'https://picsum.photos/seed/item2/200/140'),
ProductModel(tittle: 'реклама', desc: 'здесь могла быть ', desc2: 'ваша реклама', imageUrl: 'https://picsum.photos/seed/item3/200/140'),
ProductModel(tittle: 'реклама', desc: 'здесь могла быть ', desc2: 'ваша реклама', imageUrl: 'https://picsum.photos/seed/item4/200/140'),
ProductModel(tittle: 'реклама', desc: 'здесь могла быть ', desc2: 'ваша реклама', imageUrl: 'https://picsum.photos/seed/item5/200/140')
];
class Trader{
  final String name;
  final String imageUrl;
  final IconData icon;
  final String desc;
  final IconData icon2;
  final String quantity;
  Trader({
    required this.name,required this.imageUrl,
    required this.icon,required this.desc,
    required this.icon2,required this.quantity,
  });
  List<Trader> traders=[
    Trader(name: 'Иванов Иван', imageUrl: 'mark1.jpg', icon: Icons.star, desc: 'отзывы', icon2: Icons.arrow_forward, quantity: '(20)'),
    Trader(name: 'Петров Петр', imageUrl: 'mark2.jpg', icon: Icons.star, desc: 'отзывы', icon2: Icons.arrow_forward, quantity: '(15)'),
    Trader(name: 'Сидоров Сидор', imageUrl: 'mark3.jpg', icon: Icons.star, desc: 'отзывы', icon2: Icons.arrow_forward, quantity: '(30)'),
  ];
 
  }


class MainApp extends StatefulWidget {
  

 

  final  String text='Лондон';
  
  @override
  State<MainApp> createState() => _MainAppState();
   
  





}
class _MainAppState extends State<MainApp> {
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
    return  Scaffold(backgroundColor: Colors.black,
  
      body:Column(

        children: [
          Row(
            children: [
       CircleAvatar(
              radius: 25,
              backgroundColor: Colors.deepOrangeAccent,
              child:
          Icon(Icons.location_on_outlined, size: 35, color: Colors.white,),
          ),
      SizedBox(width: 30,height: 10,),

     
         
          Text('ваш город:', style: TextStyle(fontSize: 20, color: Colors.white),),
          Text('Лондон', style: TextStyle(fontSize: 20, color: Colors.white,fontWeight: FontWeight.bold,decoration: TextDecoration.underline,decorationThickness: 2,decorationColor: Colors.white),),
            ]
          ),
   SizedBox(height: 20,),
      
 SizedBox(width: 600,height: 40, child: 
           FloatingActionButton(onPressed: (){},child:Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             
            
          Expanded(child: Icon(Icons.search,size: 20,color: Colors.white,),),
          SizedBox(width: 10,),
          Text('введите название товара',style: TextStyle(color: Colors.grey),),
           SizedBox(width: 350,),
           Text(''),
         
            ]
           ),
           backgroundColor: Color(0xFF121212),
            ),
 ),
 SizedBox(height: 180,child: PageView(
  controller: _controller,
  children: [
    banner(),
    banner2(),
    
  ],
 ),),
 SizedBox(height: 10,width: 2,),
 Row(
  mainAxisAlignment: MainAxisAlignment.end,
  children: List.generate(2, (index){
    return AnimatedContainer(duration: Duration(milliseconds: 300),
    margin: EdgeInsets.symmetric(horizontal: 4),
    width: _currentPage==index?60:10,height: 10,
    decoration: BoxDecoration(color: _currentPage==index?Colors.deepOrangeAccent:Colors.grey,borderRadius: BorderRadius.circular(5)),);
  })
    
  
 ),

  



 Expanded(
  child: ListView.builder(itemCount: list.length, itemBuilder:(context, index){
  final product=list[index];
  return ListTile(
    title: Image(image:   NetworkImage(product.imageUrl)),
    subtitle: Text(product.tittle,style: TextStyle(color: Colors.white),),
  );
  } ),
 ),
 Row(
crossAxisAlignment: CrossAxisAlignment.start,
  children: [
 SizedBox(height: 16,),
 Text('категории',style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold,color: Colors.white),),
 SizedBox(width: 400,height: 20,),
 Text('посмотреть все',style: TextStyle(decoration: TextDecoration.underline,decorationThickness: 2,decorationColor: Colors.deepOrange,color: Colors.deepOrange),),
            
  ]
 ),
  SingleChildScrollView(
scrollDirection: Axis.horizontal,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        
        CircleAvatar(
          radius: 55,
          backgroundImage:  NetworkImage(   'https://picsum.photos/seed/cat1/200/200'),
          
        ),

     
         SizedBox(width: 20,),
          CircleAvatar(
          radius: 55,
          backgroundImage:  NetworkImage(   'https://picsum.photos/seed/cat1/200/200'),
        ),
        SizedBox(width: 20,),
          CircleAvatar(
          radius: 55,
          backgroundImage:  NetworkImage(   'https://picsum.photos/seed/cat1/200/200'),
        ),
        SizedBox(width: 20,),
          CircleAvatar(
          radius: 55,
          backgroundImage:NetworkImage(   'https://picsum.photos/seed/cat1/200/200'),
        ),
        SizedBox(width: 20,),
          CircleAvatar(
          radius: 55,
          backgroundImage:  NetworkImage(   'https://picsum.photos/seed/cat1/200/200'),
        ),
          SizedBox(width: 20,),
          CircleAvatar(
          radius: 55,
          backgroundImage:  NetworkImage(   'https://picsum.photos/seed/cat1/200/200'),
        ),  SizedBox(width: 20,),
          CircleAvatar(
          radius: 55,
          backgroundImage:  NetworkImage(   'https://picsum.photos/seed/cat1/200/200'),
        ),  SizedBox(width: 20,),
          CircleAvatar(
          radius: 55,
          backgroundImage:  NetworkImage(   'https://picsum.photos/seed/cat1/200/200'),
        ),
      ],
    ),
  ),


SizedBox(height: 1,),
Text('рекомендации',style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold,color: Colors.white),),
      
 
  

   SingleChildScrollView(
    child:    

  Padding(
  padding:  EdgeInsets.only(bottom: 12),
   child:
   Column(
    children: [
   

Row(
  children: [


    Flexible(child: Productspage(tittle: 'наушники Beats by Dre', desc: 'анкеты', imageUrl: 'https://picsum.photos/seed/item1/200/140',price: '400000W',),),
    SizedBox(width: 12,),
     Flexible(child: Productspage(tittle: 'очки Prado', desc: 'анкеты', imageUrl: 'https://picsum.photos/seed/item1/200/140',price: '800000W',),),
   
  

  ]
),
SizedBox(height: 12,),
Row(
  children: [
            Flexible(child: Productspage(tittle: 'наушники Beats by Dre', desc: 'анкеты', imageUrl: 'https://picsum.photos/seed/item1/200/140',price: '400000W',),),
        SizedBox(height: 12,),
         Flexible(child: Productspage(tittle: 'наушники Beats by Dre', desc: 'анкеты', imageUrl: 'https://picsum.photos/seed/item1/200/140',price: '8000000W',),),
  
         
    
  ]
         )
  
  ]
  ),
  
    
    
   ),
    
    
      
      
        
   )
    
        ]
      )
    
      
    );

       
   
   
      

  


      
      
   
            
        
   
  
      

  
  

  

                          


  
  

        
        
      
      
      
    
    
      
    
  }
  
  Widget banner() {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 16),
    padding: EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.orange,
      borderRadius: BorderRadius.circular(20),
    ),
    child:Row(
      
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
        Text('Реклама', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),),
        SizedBox(height: 2,),
        Text('здесь могла быть', style: TextStyle(fontSize: 18, color: Colors.white),),
        SizedBox(height: 2,),
        Text('ваша реклама', style: TextStyle(fontSize: 18, color: Colors.white),),

    
   
          
      ],
    ),
        ),
         Icon(Icons.campaign, size: 150, color: Colors.white,),
      
      ]
    )
  );

  
}

  
    Widget banner2() {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 16),
    padding: EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.red,
      borderRadius: BorderRadius.circular(20),
    ),
    child:Row(
      
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
        Text('Но ее', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),),
        SizedBox(height: 2,),
        Text('здесь нет', style: TextStyle(fontSize: 18, color: Colors.white),),
        

    
   
          
      ],
    ),
        ),
         Icon(Icons.campaign, size: 150, color: Colors.white,),
      
      ]
    )
  );

  
}



  
 
}

