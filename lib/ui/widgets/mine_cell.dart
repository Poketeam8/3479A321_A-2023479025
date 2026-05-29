import 'package:flutter/material.dart';

import '../../models/cell_model.dart';

class MineCell extends StatelessWidget {

  final CellModel cell;

  final VoidCallback onTap;

  const MineCell({
    super.key,
    required this.cell,
    required this.onTap,
  });

  Widget _buildCellContent() {

    if (!cell.isRevealed) {

      return const SizedBox.shrink();
    }

    if (cell.isBomb) {

      return Image.asset(

        'assets/icons/Bomba.png',

        width: 30,
        height: 30,

        fit: BoxFit.contain,
      );
    }

    if (cell.adjacentMines == 0) {

      return const SizedBox.shrink();
    }

    Color numberColor;

    switch (cell.adjacentMines) {

      case 1:
        numberColor = Colors.blue;
        break;

      case 2:
        numberColor = Colors.green;
        break;

      case 3:
        numberColor = Colors.red;
        break;

      case 4:
        numberColor = Colors.purple;
        break;

      case 5:
        numberColor = Colors.brown;
        break;

      default:
        numberColor = Colors.black87;
    }

    return Text(

      '${cell.adjacentMines}',

      style: TextStyle(

        fontWeight: FontWeight.bold,

        fontSize: 20,

        color: numberColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return GestureDetector(

      onTap: onTap,

      child: Container(

        decoration: BoxDecoration(

          color: cell.isRevealed
              ? const Color.fromARGB(255, 194, 194, 194)
              : theme.colorScheme.secondary,

          border: Border.all(

            color: theme.colorScheme.outline,

            width: 1.5,
          ),
        ),

        child: Center(
          child: _buildCellContent(),
        ),
      ),
    );
  }
}