import 'package:flutter/material.dart';
import 'package:stylemap/stylemap.dart';

import 'Barra.dart';
import 'Locali_Atual.dart';

class Mapa extends StatefulWidget {
  const Mapa({super.key});

  @override
  State<Mapa> createState() => _MapaState();
}

class _MapaState extends State<Mapa> {
  final controller = StyleMapController();

  @override
  void initState() {
    super.initState();
    // Aguarda a tela montar e apenas chama a classe de localização
    WidgetsBinding.instance.addPostFrameCallback((_) {
      LocaliAtual.irParaLocalizacaoAtual(controller);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Barra(texto: 'Mapa'),
      body: StyleMapView(controller: controller, showUserLocation: true),
    );
  }
}
