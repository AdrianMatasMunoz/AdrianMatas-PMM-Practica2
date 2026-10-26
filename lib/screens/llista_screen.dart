import 'dart:async';

import 'package:flutter/material.dart';

class LlistaScreen extends StatefulWidget {
  const LlistaScreen({super.key});

  @override
  State<StatefulWidget> createState() => _LlistaScreenState();
}

class _LlistaScreenState extends State<LlistaScreen> {
  final List<int> _llistaNombres = [];
  int _darrerItem = 0;
  final ScrollController _scrollController = ScrollController();
  bool _estaCarregant = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Llistes"),
      ),
      body: Stack(
        children: [
          _crearLlista(),
          _crearLoading()
        ],
      )
    );
  }

  @override
  void initState() {
    super.initState();
    _carregaNou();
    _scrollController.addListener(() {
      print(_scrollController.position.pixels);
      if(_scrollController.position.pixels == 0) {
        print("Scroll a l'inici");
      } else {
        print("Scroll al final");
        fetchData();
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _scrollController.dispose();
  }
  
  Widget _crearLlista() {
    return RefreshIndicator(
      onRefresh: obtenirPagina,
      child: ListView.builder(
        controller: _scrollController,
        itemCount: _llistaNombres.length,
        itemBuilder: (BuildContext context, int index) {
          return FadeInImage(
            placeholder: AssetImage("assets/jar-loading.gif"), 
            image: NetworkImage("https://picsum.photos/id/${_llistaNombres[index]}/200/300")
          );
        }
      )
    );
  }

  Future<Null> obtenirPagina() async {
    final Duration duration = Duration(seconds: 2);
    Timer(duration, (){
      _llistaNombres.clear();
      _darrerItem++;
      _carregaNou();
    });
    return Future.delayed(duration);
  }

  Widget _crearLoading() {
    if(!_estaCarregant) {
      return Container();
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.max,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator()
          ],
        ),
        SizedBox(height: 15)
      ],
    );
  }

  void _carregaNou() {
    for(int i = 0; i < 5; i++) {
      _llistaNombres.add(_darrerItem);
      _darrerItem++;
    }
    setState(() {});
  }

  Future<Timer> fetchData() async {
    _estaCarregant = true;
    setState(() {});
    final Duration duration = Duration(seconds: 2);
    return Timer(duration, peticioHTTP);
  }

  void peticioHTTP() {
    _estaCarregant = false;
    _carregaNou();
    _scrollController.animateTo(
      _scrollController.position.pixels + 100,
      duration: Duration(milliseconds: 250),
      curve: Curves.fastOutSlowIn
    );
  }
}