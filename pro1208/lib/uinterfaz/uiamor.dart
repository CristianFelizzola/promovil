import 'package:flutter/material.dart';
import 'package:pro1208/api/camor.dart';

class Jose {
  Future<void> bayona(BuildContext context) async {
    final a = await buscaramistad();
    if (!context.mounted) return;
    await showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Scaffold(
          appBar: AppBar(title: Text('Las amistades de Jose')),
          body: ListView.builder(
            itemCount: a.length,
            itemBuilder: (BuildContext context, int i) {
              return ListTile(
                title: Text(a[i].email),
                subtitle: Text(a[i].body),
                trailing: Text(a[i].id.toString()),
              );
            },
          ),
        );
      },
    );
  }
}