import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String name;
  final String age;
  final String weight;
  final String height;
  const ResultPage({
    super.key,
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Данные пользователя',style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1.0),
        child: Container(color: Colors.black, height: 1.0),
      ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Имя: $name',style: TextStyle(fontSize: 20,fontWeight:  FontWeight.normal),),
            Text('Возраст: $age',style: TextStyle(fontSize: 20,fontWeight:  FontWeight.normal),),
            Text('Вес: $weight',style: TextStyle(fontSize: 20,fontWeight:  FontWeight.normal),),
            Text('Рост: $height',style: TextStyle(fontSize: 20,fontWeight:  FontWeight.normal),),
            
          ],
        ),
      ),
    );
  }
}