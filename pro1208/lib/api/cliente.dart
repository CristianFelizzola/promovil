import 'dart:convert';

import 'package:flutter/foundation.dart';


import 'package:http/http.dart' as http;

Future<List<client>> buscaramor3() async {
  final direccion = Uri.parse("http://127.0.0.1:5000/clientes_api");

  final respuesta = await http.get(direccion);

  return compute(pasarInfo, respuesta.body);
}

List<client> pasarInfo(String respuesta) {
  final pasar = json.decode(respuesta).cast<Map<String, dynamic>>();

  return pasar.map<client>((json) => client.fromJson(json)).toList();
}

Future<void> crearCliente(String nif, String nombre, String direccion, String telefono) async {
  final direccion_url = Uri.parse("http://127.0.0.1:5000/clientes_api");
  
  try {
    final respuesta = await http.post(
      direccion_url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'nif': nif,
        'nombre': nombre,
        'direccion': direccion,
        'telefono': telefono,
      }),
    );
    
    if (respuesta.statusCode != 200 && respuesta.statusCode != 201) {
      throw Exception('Error al registrar cliente: ${respuesta.statusCode}');
    }
  } catch (e) {
    throw Exception('Error de conexión: $e');
  }
}

class client {
  final direccion;

  final nif;

  final nombre;

  final telefono;

  client({this.direccion, this.nif, this.nombre, this.telefono});

  factory client.fromJson(Map<String, dynamic> json) {
    return client(
      direccion: json["direccion"], 
      nif: json["nif"],
      nombre: json["nombre"],
      telefono: json["telefono"],
        );
  }
}