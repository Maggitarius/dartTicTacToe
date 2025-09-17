import 'package:dart_application_1/dart_application_1.dart' as dart_application_1;
import 'dart:io';
import 'dart:math';

void main() {
  // во тут цикл для бесконечной игры + выбор с кем играть
  while (true) {
    print("выберите режим:");
    print("1) игрок против игрока");
    print("2) игрок против компьютера");
    stdout.write("Ваш выбор: ");
    String? modeInput = stdin.readLineSync();
    int mode = int.tryParse(modeInput ?? "") ?? 1;
    // во тут поле создается (синтаксис суперджавешный лол)
    int size = 0;
    while (size < 3 || size > 9) {
      stdout.write("введите размер поля (3-9): ");
      String? input = stdin.readLineSync();
      size = int.tryParse(input ?? "") ?? 0;
    }

    List<List<String>> board =
        List.generate(size, (_) => List.generate(size, (_) => "."));
    // во тут рандомится кто первый ходить будет
    String currentPlayer = Random().nextBool() ? "X" : "O";
    print("первый ход за: $currentPlayer");

    bool gameOver = false;
    while (!gameOver) {
      printBoard(board);

      int row = -1, col = -1;

      if (mode == 2 && currentPlayer == "O") {
        // во тут комп ходит
        List<List<int>> freeCells = [];
        for (int i = 0; i < size; i++) {
          for (int j = 0; j < size; j++) {
            if (board[i][j] == ".") freeCells.add([i, j]);
          }
        }
        var move = freeCells[Random().nextInt(freeCells.length)];
        row = move[0];
        col = move[1];
        print("компьютер ходит: ${row + 1} ${col + 1}");
      } else {
        stdout.write("$currentPlayer, введите ход (ряд колонка, напр. 1 2): ");
        String? move = stdin.readLineSync();
        if (move == null) continue;
        List<String> parts = move.split(" ");
        if (parts.length != 2) continue;
        row = int.tryParse(parts[0]) ?? -1;
        col = int.tryParse(parts[1]) ?? -1;
        row--;
        col--;
      }
      // во тут проверка на реализуемость хода
      if (row < 0 || col < 0 || row >= size || col >= size || board[row][col] != ".") {
        print("Неверный ход, попробуйте снова.");
        continue;
      }

      board[row][col] = currentPlayer;

      if (checkWin(board, currentPlayer)) {
        printBoard(board);
        print("$currentPlayer затащил!");
        gameOver = true;
      } else if (isDraw(board)) {
        printBoard(board);
        print("ничья! (мда уж могли и постараться)");
        gameOver = true;
      } else {
        currentPlayer = currentPlayer == "X" ? "O" : "X";
      }
    }

    stdout.write("Еще по одной? (y/n): ");
    String? again = stdin.readLineSync();
    if (again == null || again.toLowerCase() != "y") {
      break;
    }
  }
}

void printBoard(List<List<String>> board) {
  int size = board.length;
  stdout.write("  ");
  for (int i = 0; i < size; i++) {
    stdout.write("${i + 1} ");
  }
  print("");
  for (int i = 0; i < size; i++) {
    stdout.write("${i + 1} ");
    for (int j = 0; j < size; j++) {
      stdout.write("${board[i][j]} ");
    }
    print("");
  }
}
// ну тут мне уже лень комы писать, и так все видно понятно че происходит
bool checkWin(List<List<String>> board, String player) {
  int size = board.length;

  // проверка строк и столбцов
  for (int i = 0; i < size; i++) {
    if (board[i].every((cell) => cell == player)) return true;
    if (List.generate(size, (j) => board[j][i]).every((cell) => cell == player)) return true;
  }

  // проверка диагоналей
  if (List.generate(size, (i) => board[i][i]).every((cell) => cell == player)) return true;
  if (List.generate(size, (i) => board[i][size - 1 - i]).every((cell) => cell == player)) return true;

  return false;
}
// а тут на ничью проверка прост
bool isDraw(List<List<String>> board) {
  for (var row in board) {
    if (row.contains(".")) return false;
  }
  return true;
}
