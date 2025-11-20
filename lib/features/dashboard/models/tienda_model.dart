// lib/features/dashboard/models/tienda_model.dart
class TiendaModel {
  final String id;
  final String nombre;
  final String direccion;
  final String nit;
  final String tipo;

  TiendaModel({
    required this.id,
    required this.nombre,
    required this.direccion,
    required this.nit,
    required this.tipo,
  });

  factory TiendaModel.fromJson(Map<String, dynamic> json) {
    return TiendaModel(
      id: json['id'] ?? '',
      nombre: json['nombre'] ?? '',
      direccion: json['direccion'] ?? '',
      nit: json['nit'] ?? '',
      tipo: json['tipo'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'nombre': nombre,
    'direccion': direccion,
    'nit': nit,
    'tipo': tipo,
  };
}