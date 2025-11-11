import 'dart:convert';

import 'package:flutter/foundation.dart';


import 'package:http/http.dart' as http;


Future<List<rev>> buscaramor5() async {
  final direccion = Uri.parse("http://127.0.0.1:5000/revisiones_api");

  final respuesta = await http.get(direccion);

  return compute(pasarInfo, respuesta.body);
}

List<rev> pasarInfo(String respuesta) {
  final pasar = json.decode(respuesta).cast<Map<String, dynamic>>();

  return pasar.map<rev>((json) => rev.fromJson(json)).toList();
}

class rev {
  final codigo;

  final matricula;

  final filtro;

  final aceite;

  final frenos;


  rev({this.codigo, this.matricula, this.filtro, this.aceite, this.frenos});

  factory rev.fromJson(Map<String, dynamic> json) {
    return rev(
      codigo: json ["codigo"],
      matricula: json["matricula"], 
      filtro: json["filtro"],
      aceite: json["aceite"],
      frenos: json["frenos"],
    
        );
  }
}