

import 'package:flutter/material.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();
    
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          centerTitle: true,
          title: Center(
            child: Stack(
              children: [
                Container(
                  height: 48,width: double.infinity,
                color: Color.fromARGB(247, 247, 247, 247),
                padding: EdgeInsets.all(16),
                margin: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    spreadRadius: 3,blurRadius: 1, offset: Offset(1, 0)
                  )
                  ],
                ),
                ),
                
                TextField(maxLines: 2, 
                decoration: InputDecoration.collapsed(hintText: 'Поиск...', 
                hintStyle: TextStyle(color: Colors.grey))),
              ],
            )
            
          ),
          backgroundColor: Color.fromARGB(255, 255, 255, 255),
          shadowColor: Colors.black,
          elevation: 3,
          
      ),
      
      backgroundColor: const Color.fromARGB(255, 241, 241, 241),
      
    );
    
}}