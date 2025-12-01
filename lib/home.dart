import 'package:flutter/material.dart';
import 'package:food/foodbutton.dart';
import 'package:food/foodcard.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _FoodState();
}

class _FoodState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Colors.blue,
        toolbarHeight: 120,
      
        title:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             CircleAvatar(
          radius: 30,
          // backgroundImage: NetworkImage(""),
        ),
             RichText(
          text:TextSpan(text: "Choose",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.black),
          children: [
              TextSpan(text: "\nYour Favorite",
              style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.black)
              ),
              TextSpan(text: " Food",
              style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.red)
              )
          ]
          ),
          
        ),]),
        actions: [
          Icon(Icons.notifications_none,
          size: 30,)
        ],

      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10,),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      labelText: "Search",
                      labelStyle: TextStyle(fontSize: 25),
                      border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      
                      ),
                      prefixIcon: Icon(Icons.search,size: 25,)
                    ),
                  ),
                ),
                SizedBox(width: 10,),
               IconButton(onPressed: (){},
               style: IconButton.styleFrom(
                backgroundColor: Colors.red.shade600,
                foregroundColor: Colors.white,
                shape: CircleBorder()
               ),
                icon: Icon(Icons.tune,size: 40,))
              ],
            ),
            SizedBox(height: 15,),
         SingleChildScrollView(
            scrollDirection: Axis.horizontal,
          child:  Row(
                children: [
                 Foodbutton( text: "All",),
                  Foodbutton( text: "Pizza"),
                   Foodbutton(text: "Burger"),
                  Foodbutton(text: "Drinks"),
                  Foodbutton(text: "Snacks"),
                  Foodbutton(text: "Dessert"),
                 
                ],
              ),
         ),
         SizedBox(height: 10,),
         Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Popular Food",style: TextStyle(fontSize: 21,
            fontWeight: FontWeight.bold),),
              Text("See All",style: TextStyle(fontSize: 21,
            fontWeight: FontWeight.bold,color: Colors.red),)
          ],
         ),
           SizedBox(height: 10,),
         SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
        
            children: [
            Foodcard(
              img: "image/burger.png",
               text: "Hamburger",
               text1: "Rs.250.0"),
                Foodcard(
              img: "image/burger.png",
               text: "Hamburger",
               text1: "Rs.250.0"),
                Foodcard(
              img: "image/burger.png",
               text: "Hamburger",
               text1: "Rs.250.0"),
                Foodcard(
              img: "image/burger.png",
               text: "Hamburger",
               text1: "Rs.250.0")
            ],
          ),
         ),
           SizedBox(height: 10,),
         Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Nearest",style: TextStyle(fontSize: 21,
            fontWeight: FontWeight.bold),),
              Text("See All",style: TextStyle(fontSize: 21,
            fontWeight: FontWeight.bold,color: Colors.red),)
          ],
         ),
            SizedBox(height: 10,),
         SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
        
            children: [
                Foodcard(
              img: "image/burger.png",
               text: "Hamburger",
               text1: "Rs.250.0"),
                Foodcard(
              img: "image/burger.png",
               text: "Hamburger",
               text1: "Rs.250.0"),
                Foodcard(
              img: "image/burger.png",
               text: "Hamburger",
               text1: "Rs.250.0"),
                Foodcard(
              img: "image/burger.png",
               text: "Hamburger",
               text1: "Rs.250.0")
            ],
          ),
         ),
          ],
        ),
      ),
    
    
    );
  }
}