import 'package:flutter/material.dart';
import 'package:flutter_application_7/result.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => RegistrationPageState();
}

class RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final weightController = TextEditingController();
  final heightController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    weightController.dispose();
    heightController.dispose();
    super.dispose();
  }

  void submitForm() {
    if (_formKey.currentState!.validate()) {
      try {
          final age = int.parse(ageController.text);
      final weight = double.parse(weightController.text);
      final height = double.parse(heightController.text);

      if (age > 200) {
        throw Exception("Возраст не может быть больше 200 лет");
      }
      if (height > 300) {
        throw Exception("Рост не может быть больше 300 см (3 метра)");
      }
      if (weight > 1000) {
        throw Exception("Вес не может быть больше 1000 кг");
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultPage(
            name: nameController.text,
            age: ageController.text,
            weight: weightController.text,
            height: heightController.text,
          ),
        ),
      );

    } catch (e) {
      String errorMessage = "Ошибка ввода";
      
      if (e is FormatException) {
        errorMessage = "Пожалуйста, вводите только цифры в поля возраста, веса и роста";
      } 
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Анкета")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Ваше имя"),
                validator: (v) {
                if (v == null || v.isEmpty) {
                 return "Введите ваше имя";
                }
               }
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Возраст"),
                 validator: (v) {
                if (v == null || v.isEmpty) {
                 return "Введите ваш вохраст";
               }
                 }
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Вес "),
                validator: (v) {
               if (v == null || v.isEmpty) {
               return "Введите ваш вес";
                }
                }
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: heightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Рост "),
                   validator: (v) {
                 if (v == null || v.isEmpty) {
                  return "Введите ваш рост";
                 }
               }
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: submitForm,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text("Сохранить"),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
}

