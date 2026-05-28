import 'dart:math';
import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:flutter/material.dart';
import '../models/cell_model.dart';

class GameViewModel extends ChangeNotifier {

  late List<CellModel> _cells;

  final AudioPlayer _sfxPlayer = AudioPlayer();

  StreamSubscription? _accelerometerSubscription;

  List<CellModel> get cells => _cells;

  bool _isGameOver = false;

  bool get isGameOver => _isGameOver;

  GameViewModel() {
    _generateBoard();
    _initAccelerometer();
  }

  void _playSound(String fileName) async {

    await _sfxPlayer.release();

    await _sfxPlayer.play(
      AssetSource('audio/$fileName'),
    );
  }

  void _initAccelerometer() {

    _accelerometerSubscription =
        accelerometerEventStream().listen(

      (AccelerometerEvent event) {

        print(event.x.abs());

        if (_isGameOver &&
            event.x.abs() > 15.0) {

          restartGame();
        }
      },
    );
  }

  void _generateBoard() {

    _cells = List.generate(
      64,
      (i) => CellModel(index: i),
    );

    Random random = Random();

    int bombsPlanted = 0;

    while (bombsPlanted < 10) {

      int index = random.nextInt(64);

      if (!_cells[index].isBomb) {

        _cells[index].isBomb = true;

        bombsPlanted++;
      }
    }
  }

  void revealCell(int index) {

    if (_isGameOver ||
        _cells[index].isRevealed) {
      return;
    }

    _cells[index].isRevealed = true;

    if (_cells[index].isBomb) {

      _playSound('explosion.mp3');

      _isGameOver = true;

      _revealAll();

    } else {

      _playSound('click.mp3');
    }

    bool won = _cells
        .where((cell) => !cell.isBomb)
        .every((cell) => cell.isRevealed);

    if (won) {

      _playSound('victory.mp3');

      _isGameOver = true;
    }

    notifyListeners();
  }

  void _revealAll() {

    for (var cell in _cells) {
      cell.isRevealed = true;
    }

  }

  void restartGame() {

    _isGameOver = false;

    _generateBoard();

    notifyListeners();
  }

  @override
  void dispose() {

    _accelerometerSubscription?.cancel();

    _sfxPlayer.dispose();

    super.dispose();
  }
}