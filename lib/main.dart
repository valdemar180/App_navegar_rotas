import 'package:flutter/material.dart';

import 'Barra.dart';
import 'HomeBody.dart';

void main() {
  runApp(const app_mobile());
}

class app_mobile extends StatelessWidget {
  const app_mobile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        appBar: Barra(texto: "PAGINA HOME"),
        body: Homebody(),
      ),
    );
  }
}
