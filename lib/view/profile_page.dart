import 'package:flutter/material.dart';
import '../view/home_screen.dart';
import '../controller/counter_controller.dart';
import 'package:get/get.dart';

class ProfilePage extends StatelessWidget {
   ProfilePage({super.key});

  

  

CounterController controller = Get.find(CounterController());

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        
        
      ),
      body: Center(
        
        child: Column(
          
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            GetBuilder<CounterController>(
              builder: (count){
               return Text(
              '$count.counter',
              style: Theme.of(context).textTheme.headlineMedium,
            );
              }
              ),

            
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:
        controller.incrementCounter,
        
        tooltip:'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
