import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State <MainApp> createState() => _MainAppState();
}

class _MainAppState extends State <MainApp>{
  TextEditingController tareaController = TextEditingController();
  TextEditingController resultadoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(

        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const  Text('Gerenciador de tarefas', style: TextStyle(color: Colors.white),),
        ),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Tarea:'),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 250,
                    child: TextField(
                      controller: tareaController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Ingrese tarea',
                      ),
                    ),
                  )
                ]
              ),

              const SizedBox(height: 10),  

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(onPressed: (){
                    String tarea = tareaController.text;
                    resultadoController.text = tarea.toString();
                  },
                  child: const Text('Agregar tarea'),
                  )
                ],
              ),

              const SizedBox(height: 10),

              const Text('TAREAS:'),

              const SizedBox(height: 10),

              SizedBox(
                width: 250,
                child: TextField(
                  controller: resultadoController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                ),
              )
            ],
          )
          
        ),
      ),
    );
  }
}

