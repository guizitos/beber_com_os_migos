import 'package:flutter/material.dart';
import '../models/carta.dart';

class FiltrosWidget extends StatelessWidget {
  final List<String> categorias;
  final Set<String> selecionadas;
  final void Function(String) onToggleCategoria;

  final Set<Nivel> niveisSelecionados;
  final void Function(Nivel) onToggleNivel;

  final bool permitir18;
  final void Function(bool) onToggle18;

  const FiltrosWidget({
    super.key,
    required this.categorias,
    required this.selecionadas,
    required this.onToggleCategoria,
    required this.niveisSelecionados,
    required this.onToggleNivel,
    required this.permitir18,
    required this.onToggle18,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final c in categorias)
              FilterChip(
                label: Text(c),
                selected: selecionadas.contains(c),
                onSelected: (_) => onToggleCategoria(c),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: Nivel.values.map((n) {
            final selected = niveisSelecionados.contains(n);
            return ChoiceChip(
              label: Text(_labelNivel(n)),
              selected: selected,
              onSelected: (_) => onToggleNivel(n),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Switch(
              value: permitir18,
              onChanged: onToggle18,
            ),
            const SizedBox(width: 8),
            const Text("Incluir cartas 18+"),
          ],
        ),
      ],
    );
  }

  String _labelNivel(Nivel n) {
    switch (n) {
      case Nivel.leve:
        return 'Leve';
      case Nivel.medio:
        return 'Médio';
      case Nivel.pesado:
        return 'Pesado';
    }
  }
}
