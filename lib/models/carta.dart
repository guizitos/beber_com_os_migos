import 'dart:convert';

enum Nivel { leve, medio, pesado }
enum Tipo { eu_nunca, verdade, desafio, acao, voto, regra }

Nivel nivelFrom(String s) {
  switch (s) {
    case 'leve': return Nivel.leve;
    case 'medio': return Nivel.medio;
    case 'pesado': return Nivel.pesado;
  }
  return Nivel.leve;
}

Tipo tipoFrom(String s) {
  switch (s) {
    case 'eu_nunca': return Tipo.eu_nunca;
    case 'verdade': return Tipo.verdade;
    case 'desafio': return Tipo.desafio;
    case 'acao': return Tipo.acao;
    case 'voto': return Tipo.voto;
    case 'regra': return Tipo.regra;
  }
  return Tipo.acao;
}

class Categoria {
  final String id;
  final String nome;
  final String descricao;

  const Categoria({required this.id, required this.nome, required this.descricao});

  factory Categoria.fromMap(Map<String, dynamic> m) => Categoria(
    id: m['id'] ?? '',
    nome: m['nome'] ?? '',
    descricao: m['descricao'] ?? '',
  );
}

class Carta {
  final String id;
  final String categoria;
  final Nivel nivel;
  final Tipo tipo;
  final String texto;

  // Campos opcionais/variantes conforme o tipo
  final int? goles;
  final int? golesSePular;
  final int? golesPenalidade;
  final String? golesAfetados; // ex: "todos:1", "subset:2", "quem_nao_participar:1"
  final int? golesDistribuir;
  final String? efeito; // p/ votacao
  final String? duracao; // p/ regra
  final String? restricao; // ex: "18+"

  const Carta({
    required this.id,
    required this.categoria,
    required this.nivel,
    required this.tipo,
    required this.texto,
    this.goles,
    this.golesSePular,
    this.golesPenalidade,
    this.golesAfetados,
    this.golesDistribuir,
    this.efeito,
    this.duracao,
    this.restricao,
  });

  factory Carta.fromMap(Map<String, dynamic> m) {
    return Carta(
      id: m['id'] ?? '',
      categoria: m['categoria'] ?? '',
      nivel: nivelFrom(m['nivel'] ?? 'leve'),
      tipo: tipoFrom(m['tipo'] ?? 'acao'),
      texto: m['texto'] ?? '',
      goles: m['goles'],
      golesSePular: m['goles_se_pular'],
      golesPenalidade: m['goles_penalidade'],
      golesAfetados: m['goles_afetados'],
      golesDistribuir: m['goles_distribuir'],
      efeito: m['efeito'],
      duracao: m['duracao'],
      restricao: m['restricao'],
    );
  }

  static List<Carta> listFromJson(String jsonStr) {
    final data = json.decode(jsonStr) as Map<String, dynamic>;
    final list = (data['cartas'] as List).cast<Map<String, dynamic>>();
    return list.map((e) => Carta.fromMap(e)).toList();
  }
}
