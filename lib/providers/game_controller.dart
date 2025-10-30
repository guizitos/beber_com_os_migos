import 'dart:math';
import 'package:flutter/foundation.dart';
import '../models/carta.dart';

class RegraAtiva {
  final Carta carta;
  int rodadasRestantes; // -1 == até cancelar

  RegraAtiva({required this.carta, required this.rodadasRestantes});
}

class GameController extends ChangeNotifier {
  final Random _rng = Random();
  List<Carta> _baralhoFiltrado = [];
  int _index = -1;

  // filtros
  Set<String> categoriasSelecionadas = {};
  Set<Nivel> niveisSelecionados = {Nivel.leve, Nivel.medio, Nivel.pesado};
  bool permitir18 = false;

  // estado
  Carta? cartaAtual;
  final List<RegraAtiva> regrasAtivas = [];

  void configurar(List<Carta> todas, {Set<String>? cats, Set<Nivel>? niveis, bool? nsfw}) {
    categoriasSelecionadas = cats ?? categoriasSelecionadas;
    niveisSelecionados = niveis ?? niveisSelecionados;
    permitir18 = nsfw ?? permitir18;

    _baralhoFiltrado = todas.where((c) {
      final catOk = categoriasSelecionadas.isEmpty || categoriasSelecionadas.contains(c.categoria);
      final nivOk = niveisSelecionados.contains(c.nivel);
      final restricaoOk = permitir18 || (c.restricao == null);
      return catOk && nivOk && restricaoOk;
    }).toList();

    _baralhoFiltrado.shuffle(_rng);
    _index = -1;
    cartaAtual = null;
    notifyListeners();
  }

  bool get vazio => _baralhoFiltrado.isEmpty;
  int get restante => max(0, _baralhoFiltrado.length - (_index + 1));

  Carta? proximaCarta() {
    if (_baralhoFiltrado.isEmpty) return null;
    _index++;
    if (_index >= _baralhoFiltrado.length) {
      _baralhoFiltrado.shuffle(_rng);
      _index = 0;
    }
    cartaAtual = _baralhoFiltrado[_index];
    notifyListeners();
    return cartaAtual;
  }

  void aplicarRegraAtual() {
    final c = cartaAtual;
    if (c == null || c.tipo != Tipo.regra) return;
    int rodadas = -1;
    final dur = c.duracao ?? '';
    if (dur.startsWith('ate')) {
      rodadas = -1;
    } else if (dur.contains('_rodadas')) {
      final n = int.tryParse(dur.split('_').first) ?? 2;
      rodadas = n;
    }
    regrasAtivas.add(RegraAtiva(carta: c, rodadasRestantes: rodadas));
    notifyListeners();
  }

  void decrementarRodadas() {
    for (final r in regrasAtivas) {
      if (r.rodadasRestantes > 0) r.rodadasRestantes -= 1;
    }
    regrasAtivas.removeWhere((r) => r.rodadasRestantes == 0);
    notifyListeners();
  }

  void limparRegras() {
    regrasAtivas.clear();
    notifyListeners();
  }
}
