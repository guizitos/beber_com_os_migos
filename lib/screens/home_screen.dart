import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/carta.dart';
import '../providers/game_controller.dart';
import '../services/data_repository.dart';
import '../widgets/filters.dart';
import 'play_screen.dart';
import '../theme.dart';
import '../widgets/radial_background.dart';

class HomeScreen extends StatefulWidget {
  final DataRepository repo;
  const HomeScreen({super.key, required this.repo});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Set<String> categoriasSel;
  late Set<Nivel> niveisSel;
  bool permitir18 = false;

  @override
  void initState() {
    super.initState();
    categoriasSel = widget.repo.categorias.map((e) => e.id).toSet();
    niveisSel = {Nivel.leve, Nivel.medio, Nivel.pesado};
  }

  @override
  Widget build(BuildContext context) {
    final meta = widget.repo.meta;
    final theme = Theme.of(context);
    final palette =
        Theme.of(context).extension<AppPalette>() ?? AppPalette.light;

    return Scaffold(
      appBar: AppBar(
        title: Text(meta?.nome ?? 'Bebedeira',
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600, color: palette.accent)),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: meta?.nome ?? 'Bebedeira',
              applicationVersion: meta?.versao ?? '1.0',
              children: [
                Text(meta?.descricao ?? ''),
                const SizedBox(height: 8),
                const Text('Beba com responsabilidade. Não dirija após beber.'),
              ],
            ),
          )
        ],
      ),
      body: Stack(
        children: [
          const RadialAnimatedBackground(),
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  elevation: 0,
                  color: palette.cardSurface.withOpacity(0.9),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: FiltrosWidget(
                      categorias:
                          widget.repo.categorias.map((e) => e.id).toList(),
                      selecionadas: categoriasSel,
                      onToggleCategoria: (c) {
                        setState(() {
                          if (categoriasSel.contains(c)) {
                            categoriasSel.remove(c);
                          } else {
                            categoriasSel.add(c);
                          }
                        });
                      },
                      niveisSelecionados: niveisSel,
                      onToggleNivel: (n) {
                        setState(() {
                          if (niveisSel.contains(n)) {
                            niveisSel.remove(n);
                          } else {
                            niveisSel.add(n);
                          }
                        });
                      },
                      permitir18: permitir18,
                      onToggle18: (value) {
                        setState(() {
                          permitir18 = value;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Deck visual with stacked cards and a big card-shaped Play button
                Center(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 220,
                        child: Center(
                          child: Stack(
                            clipBehavior: Clip.none,
                            alignment: Alignment.center,
                            children: [
                              // back card
                              Transform.rotate(
                                angle: -0.08,
                                child: Container(
                                  width: 240,
                                  height: 150,
                                  decoration: BoxDecoration(
                                    color:
                                        palette.cardSurface.withOpacity(0.94),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                        color:
                                            palette.accent.withOpacity(0.08)),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.black.withOpacity(0.12),
                                          blurRadius: 12,
                                          offset: const Offset(0, 6))
                                    ],
                                  ),
                                ),
                              ),
                              // middle card
                              Transform.rotate(
                                angle: 0.06,
                                child: Container(
                                  width: 260,
                                  height: 160,
                                  decoration: BoxDecoration(
                                    color:
                                        palette.cardSurface.withOpacity(0.96),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                        color:
                                            palette.accent.withOpacity(0.10)),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.black.withOpacity(0.14),
                                          blurRadius: 14,
                                          offset: const Offset(0, 8))
                                    ],
                                  ),
                                ),
                              ),
                              // top play card (button)
                              Positioned(
                                bottom: -8,
                                child: SizedBox(
                                  width: 320,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: palette.accent,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 18, horizontal: 16),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(18)),
                                      elevation: 12,
                                    ),
                                    onPressed: () {
                                      final gc = context.read<GameController>();
                                      gc.configurar(
                                        widget.repo.cartas,
                                        cats: categoriasSel,
                                        niveis: niveisSel,
                                        nsfw: permitir18,
                                      );
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (_) =>
                                                  const PlayScreen()));
                                    },
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.local_play,
                                            size: 36, color: Colors.white),
                                        const SizedBox(height: 6),
                                        Text('JOGAR',
                                            style: GoogleFonts.poppins(
                                                fontSize: 20,
                                                fontWeight: FontWeight.w800,
                                                color: Colors.white)),
                                        const SizedBox(height: 2),
                                        Text('Iniciar partida',
                                            style: GoogleFonts.poppins(
                                                color: Colors.white70,
                                                fontSize: 12)),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _modoDica(
                  icon: Icons.casino,
                  title: 'Clássico',
                  subtitle: 'Vire cartas aleatórias e siga as instruções',
                ),
                _modoDica(
                  icon: Icons.tune,
                  title: 'Custom',
                  subtitle:
                      'Use os filtros de categoria e nível para personalizar',
                ),
                _modoDica(
                  icon: Icons.flag,
                  title: 'Maratona',
                  subtitle:
                      'Adicione 1 regra a cada 3 rodadas (ative regras durante a partida)',
                ),
                const SizedBox(height: 48),
                Center(
                    child: Text('Beba com responsabilidade. 18+',
                        style: theme.textTheme.bodySmall?.copyWith(
                            color: palette.onSurfaceText.withOpacity(0.8)))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _modoDica(
      {required IconData icon,
      required String title,
      required String subtitle}) {
    final palette =
        Theme.of(context).extension<AppPalette>() ?? AppPalette.light;
    return ListTile(
      leading: CircleAvatar(
          backgroundColor: palette.accent.withOpacity(0.15),
          child: Icon(icon, color: palette.accent)),
      title: Text(title,
          style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600, color: palette.onSurfaceText)),
      subtitle: Text(subtitle,
          style: TextStyle(color: palette.onSurfaceText.withOpacity(0.85))),
    );
  }
}
