import 'package:flutter/material.dart';


class Fooddetail extends StatelessWidget {
  final String text;
    final String price;
  final String Detail;
  const Fooddetail({
      required this.text,
      required this.price,
    required this.Detail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Column(
        children: [
          Container(
            height: 470,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(180),
                bottomRight: Radius.circular(180),
              
              ),
              color: Colors.red
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 30,
                  left: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                    onPressed: (){
                    // navigation.pop(context);
                                    },
                                     icon:Icon(Icons.arrow_back_ios,size: 30,),
                                    ),
                  )
                ),
                Positioned(
                  top: 30,
                  right: 10,
                  child: Icon(Icons.more_vert,
                color: Colors.white,
                size: 30,)),
               Positioned(
        bottom: -32,  // makes the burger come out nicely
        left: 0,
        right: 0,
        child: Image.asset(
          "image/burger.png", // PNG transparent burger
          height: 390,
          fit: BoxFit.contain,
        ),)
              ],
            ),
          ),
            Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("$text",style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold
            ),),
             Text("$price",style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.red
            ),)
          ],
        ),
        
         Row(
          // mainAxisAlignment: MainAxisAlignment.center,
          // crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                fixedSize: Size(104, 10)
              ),
               child:Text("Detail",)),
            ),
             SizedBox(width: 15,),
              ElevatedButton(onPressed: (){},
            style: ElevatedButton.styleFrom(
              // backgroundColor: Colors.red,
              foregroundColor: Colors.black,
              fixedSize: Size(104, 8)
            ),
             child:Text("Reviews"))
          ],
         ),
         SizedBox(height: 10,),
         Text("$Detail",style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold
            )),
       Row(
         children: [
           ElevatedButton.icon(onPressed: (){},
           icon: Icon(Icons.add),
            label: Text("1"),
            ),
            SizedBox(width: 10,),
            ElevatedButton(onPressed: (){},
         child:Text("Add to cart"))
         ],
       )
        ],
      ),
    );
  }
}