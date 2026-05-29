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

  Timer? _timer;

  int secondsElapsed = 0;

  bool _isFirstTap = true;

  final int gridSize;

  late int totalCells;

  bool _isGameOver = false;

  List<CellModel> get cells => _cells;

  bool get isGameOver => _isGameOver;

  GameViewModel({
    required this.gridSize,
  }) {

    totalCells = gridSize * gridSize;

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

        if (
            _isGameOver &&
            event.x.abs() > 15.0
        ) {

          restartGame();
        }
      },
    );
  }

  void _generateBoard() {

    _cells = List.generate(

      totalCells,

      (i) => CellModel(
        index: i,
      ),
    );

    Random random = Random();

    int bombsPlanted = 0;

    while (bombsPlanted < 10) {

      int index =
          random.nextInt(totalCells);

      if (!_cells[index].isBomb) {

        _cells[index].isBomb = true;

        bombsPlanted++;
      }
    }

    _calculateAdjacentMines();
  }

  void _calculateAdjacentMines() {

    for (int i = 0; i < _cells.length; i++) {

      if (_cells[i].isBomb) continue;

      int row = i ~/ gridSize;

      int col = i % gridSize;

      int count = 0;

      for (int r = -1; r <= 1; r++) {

        for (int c = -1; c <= 1; c++) {

          if (r == 0 && c == 0) continue;

          int newRow = row + r;

          int newCol = col + c;

          if (
              newRow >= 0 &&
              newRow < gridSize &&
              newCol >= 0 &&
              newCol < gridSize
          ) {

            int neighborIndex =
                (newRow * gridSize) + newCol;

            if (_cells[neighborIndex].isBomb) {

              count++;
            }
          }
        }
      }

      _cells[i].adjacentMines = count;
    }
  }

  void _startTimer() {

    _timer = Timer.periodic(

      const Duration(seconds: 1),

      (timer) {

        secondsElapsed++;

        notifyListeners();
      },
    );
  }

  void revealCell(int index) {

    if (
        _isGameOver ||
        _cells[index].isRevealed
    ) {
      return;
    }

    if (_isFirstTap) {

      _isFirstTap = false;

      _startTimer();
    }

    _cells[index].isRevealed = true;

    if (_cells[index].isBomb) {

      _timer?.cancel();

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

      _timer?.cancel();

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

    _timer?.cancel();

    secondsElapsed = 0;

    _isFirstTap = true;

    _isGameOver = false;

    _generateBoard();

    notifyListeners();
  }

  @override
  void dispose() {

    _timer?.cancel();

    _accelerometerSubscription?.cancel();

    _sfxPlayer.dispose();

    super.dispose();
  }
}