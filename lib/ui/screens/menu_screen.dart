import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodels/settings_view_model.dart';

class MenuScreen extends StatefulWidget {

  const MenuScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<MenuScreen> createState() =>
      _MenuScreenState();
}

class _MenuScreenState
    extends State<MenuScreen> {

  @override
  Widget build(BuildContext context) {

    final settingsVM =
        context.watch<SettingsViewModel>();

    final username =
        settingsVM.username;

    final difficulty =
        settingsVM.difficulty;

    final gridSize =
        settingsVM.gridSize;

    return Scaffold(

      appBar: AppBar(
        title: const Text('Menú Principal'),
        centerTitle: true,
      ),

      body: Padding(

        padding: const EdgeInsets.all(24.0),

        child: Center(

          child: Column(

            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              const Icon(

                Icons.grid_on,

                size: 80,

                color: Colors.deepPurple,
              ),

              const SizedBox(height: 16),

              Text(

                '¡Hola, $username!',

                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 32),

              Card(

                elevation: 4,

                shape: RoundedRectangleBorder(

                  borderRadius:
                      BorderRadius.circular(12),
                ),

                child: Padding(

                  padding: const EdgeInsets.all(8.0),

                  child: Column(

                    children: [

                      const Text(

                        'Configuración Actual',

                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),

                      const Divider(),

                      ListTile(

                        leading: const Icon(
                          Icons.dashboard,
                          color: Colors.deepPurple,
                        ),

                        title: Text(
                          'Dificultad: $difficulty',
                        ),

                        subtitle: Text(
                          'Tablero de ${gridSize}x$gridSize',
                        ),

                        trailing: IconButton(

                          icon: const Icon(Icons.edit),

                          onPressed: () {

                            Navigator.pushNamed(
                              context,
                              '/settings',
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(

                width: double.infinity,

                height: 50,

                child: ElevatedButton.icon(

                  icon: const Icon(
                    Icons.play_arrow,
                    size: 28,
                  ),

                  label: const Text(

                    'NUEVA PARTIDA',

                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),

                  style: ElevatedButton.styleFrom(

                    backgroundColor:
                        Colors.deepPurple,

                    foregroundColor:
                        Colors.white,

                    shape: RoundedRectangleBorder(

                      borderRadius:
                          BorderRadius.circular(8),
                    ),
                  ),

                  onPressed: () {

                    Navigator.pushNamed(

                      context,

                      '/game',

                      arguments: {

                        'difficulty': difficulty,

                        'gridSize': gridSize,
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              TextButton.icon(

                icon: const Icon(Icons.history),

                label: const Text(
                  'Ver Historial de Partidas',
                ),

                onPressed: () {

                  Navigator.pushNamed(
                    context,
                    '/history',
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}