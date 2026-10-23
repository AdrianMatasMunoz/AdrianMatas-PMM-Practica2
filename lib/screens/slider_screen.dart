import 'package:flutter/material.dart';

class SliderScreen extends StatefulWidget {
  const SliderScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {
  double _valorSlider = 100;
  bool _valorCheckBox = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sliders"),
      ),
      body: Container(
        child: Column(
          children: [
            _crearSlider(),
            _crearCheckBox(),
            _crearSwitch(),
            Expanded(
              child: _crearImatge()
            )
          ],
        ),
      ),
    );
  }

  Widget _crearSlider() {
    return Slider(
      activeColor: Colors.indigo,
      label: "Grandària de la imatge",
      divisions: 20,
      value: _valorSlider,
      min: 10,
      max: 400,
      onChanged: _valorCheckBox ? null : (value) {
        setState(() {
          _valorSlider = value;
        });
      }
    );
  }

  Widget _crearImatge() {
    return Image(
      image: NetworkImage("https://p.kindpng.com/picc/s/176-1766643_come-to-the-dart-side-flutter-custom-bottom.png"),
      width: _valorSlider,
      fit: BoxFit.contain,
    );
  }

  Widget _crearCheckBox() {
    return CheckboxListTile(
      title: Text("Bloquejar Slider"),
      value: _valorCheckBox,
      onChanged: (value) {
        setState(() {
          _valorCheckBox = value!;
        });
      }
    );
  }

  Widget _crearSwitch() {
    return SwitchListTile(
      title: Text("Bloquejar Slider"),
      value: _valorCheckBox,
      onChanged: (value) {
        setState(() {
          _valorCheckBox = value;
        });
      }
    );
  }
}