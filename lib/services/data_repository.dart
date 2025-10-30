import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/carta.dart';

class MetaJogo {
  final String nome;
  final String versao;
  final String idioma;
  final String descricao;

  const MetaJogo({required this.nome, required this.versao, required this.idioma, required this.descricao});

  factory MetaJogo.fromMap(Map<String, dynamic> m) => MetaJogo(
    nome: m['nome'] ?? 'Jogo',
    versao: m['versao'] ?? '1.0',
    idioma: m['idioma'] ?? 'pt-BR',
    descricao: m['descricao'] ?? '',
  );
}

class DataRepository {
  MetaJogo? meta;
  List<Categoria> categorias = [];
  List<Carta> cartas = [];

  Future<void> load() async {
    final raw = await rootBundle.loadString('assets/data/dados_perguntas.json');
    final map = json.decode(raw) as Map<String, dynamic>;
    meta = MetaJogo.fromMap(map['meta'] ?? {});
    categorias = (map['categorias'] as List)
      .map((e) => Categoria.fromMap(e as Map<String, dynamic>)).toList();
    cartas = (map['cartas'] as List)
      .map((e) => Carta.fromMap(e as Map<String, dynamic>)).toList();
  }
}
