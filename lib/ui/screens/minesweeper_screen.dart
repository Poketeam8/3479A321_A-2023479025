import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../viewmodels/game_view_model.dart';
import '../widgets/mine_cell.dart';

class MinesweeperScreen extends StatelessWidget {

  const MinesweeperScreen({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    final viewModel =
        context.watch<GameViewModel>();

    final args =
        ModalRoute.of(context)?.settings.arguments
            as Map<String, dynamic>?;

    final String difficulty =
        args?['difficulty'] ?? 'Desconocida';

    final int gridSize =
        args?['gridSize'] ?? 8;

    return Scaffold(

      appBar: AppBar(
        title: const Text('Buscaminas'),

        actions: [

          if (viewModel.isGameOver)

          IconButton(

            tooltip: 'Compartir',

            icon: const Icon(Icons.share),

            onPressed: () {

              final String mensaje =
                  '¡Acabo de jugar Buscaminas!\n'
                  'Dificultad: $difficulty\n'
                  'Tablero: ${gridSize}x$gridSize\n'
                  'Tiempo: ${viewModel.secondsElapsed}s\n'
                  '¡Intenta superarme!';

              SharePlus.instance.share(
                ShareParams(text: mensaje),
              );
            },
          ),

          IconButton(

            tooltip: 'Reiniciar',

            icon: const Icon(Icons.refresh),

            onPressed: () {

              context
                  .read<GameViewModel>()
                  .restartGame();
            },
          ),

          IconButton(

            tooltip: 'Historial',

            icon: const Icon(Icons.history),

            onPressed: () {

              Navigator.pushNamed(
                context,
                '/history',
              );
            },
          ),

          IconButton(

            tooltip: 'Acerca de',

            icon: const Icon(Icons.person_outline),

            onPressed: () {

              Navigator.pushNamed(
                context,
                '/about',
              );
            },
          ),
        ],
      ),

      body: SafeArea(

        child: Column(

          children: [

            Container(

              height: 60,

              color: const Color.fromARGB(
                255,
                209,
                119,
                119,
              ),

              child: Row(

                mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,

                children: [

                  Row(

                    children: [

                      const Icon(
                        Icons.timer,
                        color: Colors.black,
                      ),

                      const SizedBox(width: 5),

                      Text(

                        '${viewModel.secondsElapsed}s',

                        style: const TextStyle(
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  Row(

                    children: const [

                      Icon(
                        Icons.warning,
                        color: Colors.red,
                      ),

                      SizedBox(width: 5),

                      Text(

                        '10',

                        style: TextStyle(
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  Row(

                    children: [

                      const Icon(
                        Icons.grid_on,
                        color: Colors.blue,
                      ),

                      const SizedBox(width: 5),

                      Text(

                        '${gridSize}x$gridSize',

                        style: const TextStyle(
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Text(

              'Dificultad: $difficulty',

              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            Text(

              'Tamaño: $gridSize x $gridSize',

              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            if (viewModel.isGameOver)

              const Padding(

                padding: EdgeInsets.all(8.0),

                child: Text(

                  'GAME OVER',

                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            const Divider(height: 1),

            Expanded(

              child: Center(

                child: Padding(

                  padding:
                      const EdgeInsets.all(8.0),

                  child: AspectRatio(

                    aspectRatio: 1.0,

                    child: GridView.builder(

                      physics:
                          const NeverScrollableScrollPhysics(),

                      gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(

                        crossAxisCount: gridSize,

                        crossAxisSpacing: 2.0,

                        mainAxisSpacing: 2.0,
                      ),

                      itemCount:
                          gridSize * gridSize,

                      itemBuilder:
                          (context, index) {

                        final currentCell =
                            viewModel.cells[index];

                        return MineCell(

                          cell: currentCell,

                          onTap: () =>
                              viewModel.revealCell(index),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}