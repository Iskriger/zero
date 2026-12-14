import 'package:flutter/material.dart';
import 'package:goal_tracker/DBHelper/DBHelper.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  @override
  void initState() {
    super.initState();
    
  }

  @override
  Widget build(BuildContext context) {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController subtitleController = TextEditingController();
    return Scaffold(
      //AppBar
      appBar: AppBar(
        backgroundColor: Color(0xffFFFFFF),
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        shadowColor: Colors.black.withValues(alpha: 0.25),
        elevation: 2,
        // Поисковой виджет
        title: Container(
          height: 48,
          margin: EdgeInsetsGeometry.only(bottom: 4),
          padding: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: const Color(0xffF7F7F7),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              // Тень виджета
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          // Централизованный текстовый ввод
          child: Center(
            child: TextField(
            
            // controller: ,
            decoration: InputDecoration.collapsed(
              hintText: 'Поиск целей...',
              hintStyle: TextStyle(color: Color(0xff9F8A8A), fontSize: 14),
               
            ),
            
          ),)
        ),
      ),
      backgroundColor: Color(0xffF8FAFC),
      floatingActionButton: FloatingActionButton(
        
        onPressed: (){},
        child: const Icon(Icons.add),
      ),
    );
  }
}