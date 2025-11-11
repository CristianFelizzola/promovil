import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:http/http.dart' as http;

Future<List<amistad>> buscaramistad() async {
  final direccion = Uri.parse("https://jsonplaceholder.typicode.com/comments");

  final respuesta = await http.get(direccion);

  return compute(pasarInfo, respuesta.body);
}

List<amistad> pasarInfo(String respuesta) {
  final pasar = json.decode(respuesta).cast<Map<String, dynamic>>();

  return pasar.map<amistad>((json) => amistad.fromJson(json)).toList();
}

class amistad {

  final postId;

  final id;

  final name;

  final email;

  final body;

  amistad({this.postId, this.id, this.name, this.email, this.body});

  factory amistad.fromJson(Map<String, dynamic> json) {
    return amistad(
        postId: json["postId"],
        id: json["id"], 
        name: json["name"],
        email: json["email"],
        body: json["body"],
        );
  }
}