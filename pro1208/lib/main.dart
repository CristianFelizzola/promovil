import 'package:flutter/material.dart';
import 'package:pro1208/uinterfaz/uiamistad.dart';
import 'package:pro1208/uinterfaz/uiamor.dart';
import 'package:pro1208/uinterfaz/uicliente.dart';
import 'package:pro1208/uinterfaz/uicoche.dart';
import 'package:pro1208/uinterfaz/uirevision.dart';
import 'package:pro1208/uinterfaz/uiregistro_cliente.dart';

void main(List<String> args) {
  runApp(cristian());
}

class cristian extends StatelessWidget {
  const cristian({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: '.:: App AmOr y AmIsTaD ::.',home:amistad() ,);
  }
}

class amistad extends StatefulWidget {
  const amistad({super.key});

  @override
  State<amistad> createState() => _amistadState();
}

class _amistadState extends State<amistad> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(child: Column(
        children: [
          ListTile(
            title: Text('Coches'),
             leading: Icon(Icons.airport_shuttle),
              onTap: () async {
                Navigator.pop(context);
                await Pedro().luis(context);
              }
             ),


          ListTile(
            title: Text('clientes'),
             leading: Icon(Icons.account_circle),
              onTap: () async {
                Navigator.pop(context);
                await Luz().mery(context);
              }
             ),


             ListTile(
            title: Text('Registrar Cliente'),
             leading: Icon(Icons.person_add),
              onTap: () async {
                Navigator.pop(context);
                await RegistroCliente().registrar(context);
              }
             ),


             ListTile(
            title: Text('Revisión de coches'),
             leading: Icon(Icons.add_task),
              onTap: () async {
                Navigator.pop(context);
                await Pipe().sam(context);
              }
             ),


          ListTile(
            title: Text('Amistad y amor'),
             leading: Icon(Icons.south_outlined),
              onTap: () async {
                Navigator.pop(context);
                await Jose().bayona(context);
              }
             ),


          ListTile(
            title: Text('Amor y amistad'),
             leading: Icon(Icons.favorite),
              onTap: () async {
                Navigator.pop(context);
                await Cristian().felizzola(context);
              }
              ),






          ListTile(
            title: Text('Desarrollador'),
             leading: Icon(Icons.person_2),
             onTap: () {
               Navigator.pop(context);
               Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (context) => const desarrollador(),
    ),
  );
             },
             
             
             ),
        ],
      ),),
      appBar: AppBar(
      backgroundColor: const Color.fromARGB(255, 223, 11, 11),
      title: Text(
        'AmOr y AmIsTaD',
         style: TextStyle(color: Colors.black, fontSize: 50),
         ),
      ),
      body: Center(
        child: Column(
          children: [
            Image(
              width: 300,
              height: 500,
              image: AssetImage('assets/Amor.jpg'),
                ),
                
            Text(
              'September', style: TextStyle(color: const Color.fromARGB(255, 228, 25, 25), fontSize: 50),
              ),
              Text('.::Amor y amistad::.')
          ],
        ),
          ),
    );
  }
}



class desarrollador extends StatelessWidget {
  const desarrollador({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar:AppBar(title: 
    Center(
      child: Column(
      children: [Text('Cristian Felizzola'), Text('Correo'),],
    ),
    ),
    ),
    );
                  
  }
}


