import 'dart:convert';

import 'package:flutter/foundation.dart';


import 'package:http/http.dart' as http;

Future<List<coch>> buscaramor4() async {
  final direccion = Uri.parse("http://127.0.0.1:5000/coches_api");

  final respuesta = await http.get(direccion);

  return compute(pasarInfo, respuesta.body);
}

List<coch> pasarInfo(String respuesta) {
  final pasar = json.decode(respuesta).cast<Map<String, dynamic>>();

  return pasar.map<coch>((json) => coch.fromJson(json)).toList();
}

class coch {
  final matricula;

  final marca;

  final modelo;

  final color;

  final precio;

  final cliente;

  coch({this.matricula, this.marca, this.modelo, this.color, this.precio, this.cliente});

  factory coch.fromJson(Map<String, dynamic> json) {
    return coch(
      matricula: json["matricula"], 
      marca: json["marca"],
      modelo: json["modelo"],
      color: json["color"],
      precio: json["precio"],
      cliente: json["cliente"],
        );
  }
}