import 'package:flutter/material.dart';

import 'package:pro1208/api/coche.dart';


class Pedro {
  Future<void> luis(BuildContext context) async {
    try {
      final r = await buscaramor4();
      if (!context.mounted) return;
      
      showModalBottomSheet(
        isScrollControlled: true,
        context: context, 
        builder: (context){
          return Scaffold(
            appBar: AppBar(title: Text('Los coches de Cristian')),
            body: ListView.builder(
              itemCount: r.length,
              itemBuilder: (BuildContext context, int i) {
                return Card(
                  child: Column(
                    children: [
                      Text(r[i].matricula.toString()),
                      Text(r[i].marca),
                      Text(r[i].modelo),
                      Text(r[i].color),
                      Text(r[i].precio.toString()),
                      Text(r[i].cliente.toString())
                    ],
                  )
                );
              }
            )
          ); 
        }
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'))
      );
    }
  }
}