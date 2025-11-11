import 'package:flutter/material.dart';
import 'package:pro1208/api/cliente.dart';




class Luz{
  Future<void> mery(BuildContext context) async {
    try {
      final r = await buscaramor3();
      if (!context.mounted) return;
      
      showModalBottomSheet(
        isScrollControlled: true,
        context: context, 
        builder: (context){
          return Scaffold(
            appBar: AppBar(title: Text('Los clientes de Cristian')),
            body: ListView.builder(
              itemCount: r.length,
              itemBuilder: (BuildContext context, int i) {
                return Card(
                  child: Column(
                    children: [
                      Text(r[i].nombre),
                      Text(r[i].direccion),
                      Text(r[i].nif.toString()),
                      Text(r[i].telefono)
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