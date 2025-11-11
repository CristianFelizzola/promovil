import 'package:flutter/material.dart';
import 'package:pro1208/api/camistad.dart';

class Cristian {
  Future<void> felizzola(BuildContext context) async {
    final r = await buscaramor();
    if (!context.mounted) return;
    await showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Scaffold(
          appBar: AppBar(title: Text('Los amores de Cristian')),
          body: ListView.builder(
            itemCount: r.length,
            itemBuilder: (BuildContext context, int i) {
              return ListTile(
                title: Text(r[i].title.toString()),
                subtitle: Text(r[i].body.toString()),
                trailing: Text(r[i].id.toString()),
              );
            },
          ),
        );
      },
    );
  }
}