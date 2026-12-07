import 'package:flutter/material.dart';

class HuertoInfo {
  final String titulo;
  final String descripcion;
  final String imagen;
  final TextAlign alineacion;

  HuertoInfo({
    required this.titulo,
    required this.descripcion,
    required this.imagen,
    this.alineacion = TextAlign.justify,
  });
}
