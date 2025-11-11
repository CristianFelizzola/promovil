import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:http/http.dart' as http;

Future<List<amor>> buscaramor() async {
  final direccion = Uri.parse("https://jsonplaceholder.typicode.com/posts");

  final respuesta = await http.get(direccion);

  return compute(pasarInfo, respuesta.body);
}

List<amor> pasarInfo(String respuesta) {
  final pasar = json.decode(respuesta).cast<Map<String, dynamic>>();

  return pasar.map<amor>((json) => amor.fromJson(json)).toList();
}

class amor {
  final id;

  final title;

  final userId;

  final body;

  amor({this.id, this.title, this.userId, this.body});

  factory amor.fromJson(Map<String, dynamic> json) {
    return amor(
      id: json["id"], 
      title: json["title"],
       userId: json["userId"],
        body: json["body"],
        );
  }
}