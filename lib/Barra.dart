import 'package:flutter/material.dart';

class Barra extends StatelessWidget implements PreferredSizeWidget {
  const Barra({super.key, required this.texto});
  final texto;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(texto),
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
