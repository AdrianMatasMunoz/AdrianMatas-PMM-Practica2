import 'package:flutter/material.dart';

class LlistaScreen extends StatefulWidget {
  const LlistaScreen({super.key});

  @override
  State<StatefulWidget> createState() => _LlistaScreenState();
}

class _LlistaScreenState extends State<LlistaScreen> {
  List<int> _llistaNombres = [11, 22, 33, 44, 55, 66, 77, 88, 99];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Llistes"),
      ),
      body: _crearLlista()
    );
  }
  
  Widget _crearLlista() {
    return ListView.builder(
      itemCount: _llistaNombres.length,
      itemBuilder: (BuildContext context, int index) {
        return FadeInImage(
          placeholder: AssetImage("assets/jar-loading.gif"), 
          image: NetworkImage("https://picsum.photos/id/${_llistaNombres[index]}/200/300")
        );
      }
    );
  }
}