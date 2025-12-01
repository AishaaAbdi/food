import 'package:flutter/material.dart';
import 'package:food/fooddetail.dart';
import 'package:food/home.dart';

class Foodbottomnavbar extends StatefulWidget {
  const Foodbottomnavbar({super.key});

  @override
  State<Foodbottomnavbar> createState() => _FoodbottomnavbarState();
}

class _FoodbottomnavbarState extends State<Foodbottomnavbar> {
  int currentindex=0;
  final List<Widget> pages=[
    const Home(),
    const Fooddetail( text: "Humburger", price: "Rs.250.0",
    Detail: "A hamburger is a sandwich with a beef patty, served between two soft buns, and topped with various condiments such as cheese, lettuce, and ketchup. It's a popular..",)
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentindex,
        children:pages,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentindex,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        items:[
          
          BottomNavigationBarItem(
            icon:Icon(Icons.home),
            label: "home"),
              BottomNavigationBarItem(
            icon:Icon(Icons.shopping_cart),
            label: "shoping")
        ],
        onTap: (value) => {
      
  setState(() {
    currentindex = value;
  })


        },
        ),

    );
  }
}