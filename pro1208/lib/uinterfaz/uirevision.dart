import 'package:flutter/material.dart';


import 'package:pro1208/api/revision.dart';




class Pipe {
  Future<void> sam(BuildContext context) async {
    try {
      final r = await buscaramor5();
      if (!context.mounted) return;
      
      showModalBottomSheet(
        isScrollControlled: true,
        context: context, 
        builder: (context){
          return Scaffold(
            appBar: AppBar(title: Text('Revision de los Coches')),
            body: ListView.builder(
              itemCount: r.length,
              itemBuilder: (BuildContext context, int i) {
                return Card(
                  child: Column(
                    children: [
                      Text(r[i].codigo.toString()),
                      Text(r[i].matricula.toString()),
                      Text(r[i].filtro.toString()),
                      Text(r[i].aceite.toString()),
                      Text(r[i].frenos.toString()),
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