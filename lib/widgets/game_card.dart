import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/carta.dart';
import '../theme.dart';

class GameCard extends StatelessWidget {
  final Carta carta;
  final VoidCallback onNext;
  final VoidCallback? onApplyRule;

  const GameCard({
    super.key,
    required this.carta,
    required this.onNext,
    this.onApplyRule,
  });

  @override
  Widget build(BuildContext context) {
    final palette =
        Theme.of(context).extension<AppPalette>() ?? AppPalette.light;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // subtle shadow / elevation
            Positioned.fill(
              child: Container(),
            ),
            // Card body
            Container(
              constraints: const BoxConstraints(minWidth: 280),
              decoration: BoxDecoration(
                color: palette.cardSurface,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.18),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
                border: Border.all(
                    color: palette.accent.withOpacity(0.12), width: 1.2),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // header row with category and level as small badges
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _cornerBadge(_categoriaLabel(carta.categoria), palette),
                      _cornerBadge(_nivelLabel(carta.nivel), palette,
                          icon: Icons.whatshot),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // question text styled like the face of a card
                  Text(
                    carta.texto,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: palette.onSurfaceText,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    children: [
                      _infoChip(Icons.local_drink, _golesInfo(carta), palette),
                      _infoChip(
                          Icons.category, _tipoLabel(carta.tipo), palette),
                      if (carta.restricao != null)
                        _infoChip(Icons.lock, carta.restricao!, palette),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (carta.tipo == Tipo.regra && onApplyRule != null)
                    FilledButton.icon(
                      onPressed: onApplyRule,
                      icon: const Icon(Icons.rule),
                      label: const Text('Aplicar regra'),
                    ),
                ],
              ),
            ),
            // small decorative suit-like corner marks
            Positioned(
              left: 12,
              top: 12,
              child: Text(_categoriaLabel(carta.categoria).substring(0, 1),
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: palette.accent.withOpacity(0.95))),
            ),
            Positioned(
              right: 12,
              bottom: 12,
              child: Transform.rotate(
                angle: 3.1416,
                child: Text(_categoriaLabel(carta.categoria).substring(0, 1),
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: palette.accent.withOpacity(0.95))),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _tipoLabel(Tipo t) {
    switch (t) {
      case Tipo.eu_nunca:
        return 'Eu Nunca';
      case Tipo.verdade:
        return 'Verdade';
      case Tipo.desafio:
        return 'Desafio';
      case Tipo.acao:
        return 'Ação';
      case Tipo.voto:
        return 'Votação';
      case Tipo.regra:
        return 'Regra';
    }
  }

  String _nivelLabel(Nivel n) {
    switch (n) {
      case Nivel.leve:
        return 'Leve';
      case Nivel.medio:
        return 'Médio';
      case Nivel.pesado:
        return 'Pesado';
    }
  }

  String _categoriaLabel(String id) => id
      .replaceAll('_', ' ')
      .replaceFirstMapped(RegExp(r'^[a-z]'), (m) => m.group(0)!.toUpperCase());

  String _golesInfo(Carta c) {
    if (c.goles != null) return '${c.goles} gole(s)';
    if (c.golesSePular != null) return 'Se pular: ${c.golesSePular}';
    if (c.golesPenalidade != null) return 'Penalidade: ${c.golesPenalidade}';
    if (c.golesDistribuir != null) return 'Distribuir: ${c.golesDistribuir}';
    if (c.golesAfetados != null) return c.golesAfetados!.replaceAll('_', ' ');
    if (c.efeito != null) return c.efeito!.replaceAll('_', ' ');
    if (c.duracao != null) return 'Duração: ${c.duracao!.replaceAll('_', ' ')}';
    return '—';
  }

  Widget _infoChip(IconData icon, String label, AppPalette palette) {
    return Chip(
      backgroundColor: palette.cardSurface.withOpacity(0.98),
      avatar: Icon(icon, size: 16, color: palette.accent),
      label: Text(label, style: TextStyle(color: palette.onSurfaceText)),
    );
  }

  Widget _cornerBadge(String text, AppPalette palette, {IconData? icon}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: palette.accent.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          if (icon != null) Icon(icon, size: 14, color: palette.accent),
          if (icon != null) const SizedBox(width: 6),
          Text(text,
              style: TextStyle(
                  color: palette.onSurfaceText, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
