import 'package:geolocator/geolocator.dart';
import 'package:stylemap/stylemap.dart';

class LocaliAtual {
  // Pede permissão, pega o GPS atual e já move a câmera do mapa para o local
  static Future<void> irParaLocalizacaoAtual(
    StyleMapController controller,
  ) async {
    bool servicoHabilitado = await Geolocator.isLocationServiceEnabled();
    if (!servicoHabilitado) {
      throw Exception('O GPS do celular está desativado.');
    }

    LocationPermission permissao = await Geolocator.checkPermission();
    if (permissao == LocationPermission.denied) {
      permissao = await Geolocator.requestPermission();
      if (permissao == LocationPermission.denied) {
        throw Exception('Permissão de localização negada.');
      }
    }

    if (permissao == LocationPermission.deniedForever) {
      throw Exception('Permissão negada permanentemente nas configurações.');
    }

    // Pega a posição exata
    final posicao = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // Move a câmera do mapa direto para a sua posição
    controller.moveCamera(
      StyleMapPoint(posicao.latitude, posicao.longitude),
      zoom: 16.0,
    );
  }
}
