import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_controller.dart';
import '../widgets/game_card.dart';
import '../widgets/radial_background.dart';
import '../theme.dart';

class PlayScreen extends StatefulWidget {
  const PlayScreen({super.key});

  @override
  State<PlayScreen> createState() => _PlayScreenState();
}

class _PlayScreenState extends State<PlayScreen> {
  int rodada = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final gc = context.read<GameController>();
        gc.proximaCarta();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.watch<GameController>();
    final palette =
        Theme.of(context).extension<AppPalette>() ?? AppPalette.light;

    return Scaffold(
      appBar: AppBar(
        title: Text('Partida',
            style:
                TextStyle(color: palette.accent, fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            tooltip: 'Limpar regras ativas',
            onPressed: gc.regrasAtivas.isEmpty ? null : gc.limparRegras,
            icon: const Icon(Icons.cleaning_services_outlined),
          )
        ],
      ),
      body: Stack(
        children: [
          const RadialAnimatedBackground(),
          Column(
            children: [
              if (gc.regrasAtivas.isNotEmpty) _regrasBanner(),
              Expanded(
                child: Center(
                  child: gc.cartaAtual == null
                      ? Text('Sem cartas. Ajuste os filtros e tente novamente.',
                          style: TextStyle(color: palette.onSurfaceText))
                      : ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 720),
                          child: GameCard(
                            carta: gc.cartaAtual!,
                            onNext: () {}, // handled by global button
                            onApplyRule: () {
                              gc.aplicarRegraAtual();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Regra aplicada!')),
                              );
                            },
                          ),
                        ),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20.0, vertical: 18),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                          backgroundColor: palette.accent,
                          foregroundColor: Colors.white,
                          textStyle: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w800),
                          elevation: 8,
                        ),
                        onPressed: gc.cartaAtual == null
                            ? null
                            : () {
                                setState(() => rodada += 1);
                                gc.decrementarRodadas();
                                gc.proximaCarta();
                              },
                        child: const Text('PRÓXIMO'),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12, left: 16, right: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Rodada: $rodada',
                        style: TextStyle(color: palette.onSurfaceText)),
                    Text('Restantes: ${gc.restante}',
                        style: TextStyle(color: palette.onSurfaceText)),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _regrasBanner() {
    final gc = context.watch<GameController>();
    final palette =
        Theme.of(context).extension<AppPalette>() ?? AppPalette.light;
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: palette.bannerBg.withOpacity(0.18),
        border: Border.all(color: palette.bannerBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Regras ativas',
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: palette.onSurfaceText)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final r in gc.regrasAtivas)
                Chip(
                  label: Text(
                      '${r.carta.texto}  ${r.rodadasRestantes < 0 ? "(até cancelar)" : "(${r.rodadasRestantes} rod.)"}',
                      style: TextStyle(color: palette.onSurfaceText)),
                  avatar: Icon(Icons.rule, color: palette.accent),
                  backgroundColor: palette.cardSurface.withOpacity(0.95),
                )
            ],
          )
        ],
      ),
    );
  }
}
