import 'package:flutter/material.dart';

class Nastroyki extends StatelessWidget {
  const Nastroyki ({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar( centerTitle: true,
        title: const Text("Настройки"),
         bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: Colors.black, height: 1.0),
        ),
      ),
      body: Padding(padding: EdgeInsetsGeometry.all(26),
      child: Column(
      children: [
        Container(
          width: 1000,
          height: 100,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 230, 229, 229),
            borderRadius: BorderRadius.circular(15),
          ),
          child: SwitchListTile(
            enableFeedback: false,
          title: Text('Темная тема'),
          subtitle: Text("Использовать темное                                          Oформление приложения"),
          value: false,
          onChanged: (value) {
            
          },),
        ),
      ],
      ),),
    );
    
  }
  }