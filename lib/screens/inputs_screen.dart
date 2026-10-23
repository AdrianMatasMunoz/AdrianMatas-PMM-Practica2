import 'package:flutter/material.dart';

class InputsScreen extends StatefulWidget {
  const InputsScreen({super.key});

  @override
  State<StatefulWidget> createState() => _InputsPageState();
}

class _InputsPageState extends State<InputsScreen> {
  String _nom = "";
  String _email = "";
  String _data = "";
  final TextEditingController _inputFieldDataController = TextEditingController();
  final List<String> _paisos = const ["Andorra", "Anglaterra", "Dinamarca", "Espanya", "França"];
  String _pais = "Andorra";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Inputs"),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        children: [
          _crearInput(),
          Divider(),
          _crearEmail(),
          Divider(),
          _crearPassword(),
          Divider(),
          _crearData(context),
          Divider(),
          _crearDropdown(),
          Divider(),
          _crearPersona()
        ],
      ),
    );
  }

  Widget _crearInput() {
    return TextField(
      textCapitalization: TextCapitalization.sentences,
      decoration: InputDecoration(
        counter: Text("Lletres ${_nom.length}"),
        hintText: "Nom de l'usuari",
        labelText: "Nom",
        helperText: "Posi el nom complet",
        suffixIcon: Icon(Icons.accessibility),
        icon: Icon(Icons.account_circle),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20)
        )
      ),
      onChanged: (value){
        setState(() {
          _nom = value;
        });
      },
    );
  }

  Widget _crearPersona() {
    return ListTile(
      title: Text("Nom: $_nom"),
      subtitle: Text("Correu: $_email"),
      trailing: Text(_pais),
    );
  }

  Widget _crearEmail() {
    return TextField(
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20)
        ),
        hintText: "Correu electrònic",
        labelText: "Correu electrònic",
        suffixIcon: Icon(Icons.alternate_email),
        icon: Icon(Icons.email)
      ),
      onChanged: (value) => setState(() {
        _email = value;
      }),
    );
  }

  Widget _crearPassword() {
    return TextField(
      obscureText: true,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20)
        ),
        hintText: "Password",
        labelText: "Password",
        suffixIcon: Icon(Icons.lock_open),
        icon: Icon(Icons.lock)
      ),
      onChanged: (value) => setState(() {
        
      }),
    );
  }

  void _seleccionaData(BuildContext context) async{
    DateTime? picked = await showDatePicker(
      context: context,
      locale: Locale('es', 'ES'),
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030)
    );

    if(picked != null) {
      setState(() {
        _data = picked.toString();
        _inputFieldDataController.text = _data;
      });
    }
  }

  Widget _crearData(BuildContext context) {
    return TextField(
      enableInteractiveSelection: false,
      controller: _inputFieldDataController,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20)
        ),
        hintText: "Data naixement",
        labelText: "Data naixement",
        suffixIcon: Icon(Icons.perm_contact_calendar),
        icon: Icon(Icons.calendar_today)
      ),
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
        _seleccionaData(context);
      },
    );
  }

  List<DropdownMenuItem<String>> getOptionDropdown() {
    List<DropdownMenuItem<String>> result = [];
    for(String pais in _paisos) {
      result.add(DropdownMenuItem(
        value: pais,
        child: Text(pais),
      ));
    }
    return result;
  }

  Widget _crearDropdown() {
    return Row(
      children: [
        Icon(Icons.language),
        SizedBox(width: 30),
        Expanded(
          child: DropdownButton(
            hint: Text(_pais),
            items: getOptionDropdown(),
            onChanged: (opcio) {
              setState(() {
                _pais = opcio as String;
              });
            }
          ),
        )
      ],
    );
  }
}