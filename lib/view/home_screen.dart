import 'package:flutter/material.dart';
import '../view/profile_page.dart';
import 'package:get/get.dart';

import '../controller/counter_controller.dart';
class MyHomePage extends StatelessWidget {
   MyHomePage({super.key});

  

  

 CounterController controller = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        
        title: Text("Flutter App "),
      ),
      body: Center(
        
        child: Column(
          
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            GetBuilder<CounterController>(builder:
            (count) {
              return Text(
              '$count.counter',
              style: Theme.of(context).textTheme.headlineMedium,
            );
            }
            ),


            // ElevatedButton(onPressed: (){ 
            //   var route= MaterialPageRoute(builder:(_) => ProfilePage)
              
            // }, child:
            // Text("Tap")),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
