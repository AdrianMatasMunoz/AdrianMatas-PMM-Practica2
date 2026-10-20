import 'package:flutter/material.dart';

class AlertScreen extends StatelessWidget {
  const AlertScreen({super.key});

  void _mostrarAlert(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context){
        return AlertDialog(
          title: Text("Títol Alerta"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Contingut Alerta Personalitzable"),
              FlutterLogo(size: 50)
            ],
          ),
          actions: [
            TextButton(onPressed: ()=>Navigator.of(context).pop(), child: Text("Cancel·lar")),
            TextButton(onPressed: ()=>Navigator.of(context).pop(), child: Text("Ok"))
          ],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pagina alert"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.pop(context);
        },
        child: Icon(Icons.arrow_back)
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _mostrarAlert(context),
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.blue,
            shape: StadiumBorder()
          ),
          child: Text("Botó alerta!"),
        ),
      ),
    );
  }
}