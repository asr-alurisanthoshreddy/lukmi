import 'package:flutter/material.dart';

/// Matrix representation of a QR Code.
class QrMatrix {
  final int size;
  final List<List<bool>> _grid;

  QrMatrix(this.size)
      : _grid = List.generate(size, (_) => List.filled(size, false));

  bool getModule(int row, int col) => _grid[row][col];
  void setModule(int row, int col, bool val) => _grid[row][col] = val;
}

/// Pure Dart QR Code generator for Version 3 (29x29) byte mode.
class QrGenerator {
  static const int primitivePoly = 0x11D;
  static final List<int> _exp = List.filled(256, 0);
  static final List<int> _log = List.filled(256, 0);
  static bool _initialized = false;

  static void _init() {
    if (_initialized) return;
    int x = 1;
    for (int i = 0; i < 255; i++) {
      _exp[i] = x;
      _log[x] = i;
      x <<= 1;
      if ((x & 256) != 0) {
        x ^= primitivePoly;
      }
    }
    for (int i = 255; i < 256; i++) {
      _exp[i] = _exp[i - 255];
    }
    _initialized = true;
  }

  static int _gmult(int a, int b) {
    if (a == 0 || b == 0) return 0;
    return _exp[(_log[a] + _log[b]) % 255];
  }

  static List<int> _generateEcBytes(List<int> data, int ecCount) {
    _init();
    List<int> g = [1];
    for (int i = 0; i < ecCount; i++) {
      List<int> nextG = List.filled(g.length + 1, 0);
      for (int j = 0; j < g.length; j++) {
        nextG[j] ^= _gmult(g[j], _exp[i]);
        nextG[j + 1] ^= g[j];
      }
      g = nextG;
    }

    List<int> res = List.filled(data.length + ecCount, 0);
    for (int i = 0; i < data.length; i++) {
      res[i] = data[i];
    }

    for (int i = 0; i < data.length; i++) {
      int coef = res[i];
      if (coef != 0) {
        for (int j = 0; j < g.length; j++) {
          res[i + j] ^= _gmult(g[j], coef);
        }
      }
    }

    return res.sublist(data.length);
  }

  static QrMatrix generate(String text) {
    _init();
    const int size = 29; // Version 3
    final matrix = QrMatrix(size);
    final isReserved = List.generate(size, (_) => List.filled(size, false));

    // 1. Draw Finder Patterns (7x7)
    void drawFinder(int startRow, int startCol) {
      for (int r = -1; r <= 7; r++) {
        for (int c = -1; c <= 7; c++) {
          int row = startRow + r;
          int col = startCol + c;
          if (row >= 0 && row < size && col >= 0 && col < size) {
            isReserved[row][col] = true;
            if (r >= 0 && r <= 6 && c >= 0 && c <= 6) {
              bool isDark = (r == 0 || r == 6 || c == 0 || c == 6) ||
                  (r >= 2 && r <= 4 && c >= 2 && c <= 4);
              matrix.setModule(row, col, isDark);
            } else {
              matrix.setModule(row, col, false); // Quiet border
            }
          }
        }
      }
    }

    drawFinder(0, 0);
    drawFinder(0, size - 7);
    drawFinder(size - 7, 0);

    // 2. Draw Alignment Pattern (5x5) at (20, 20)
    void drawAlignment(int centerR, int centerC) {
      for (int r = -2; r <= 2; r++) {
        for (int c = -2; c <= 2; c++) {
          int row = centerR + r;
          int col = centerC + c;
          if (!isReserved[row][col]) {
            isReserved[row][col] = true;
            bool isDark = (r.abs() == 2 || c.abs() == 2) || (r == 0 && c == 0);
            matrix.setModule(row, col, isDark);
          }
        }
      }
    }

    drawAlignment(20, 20);

    // 3. Draw Timing Patterns
    for (int i = 8; i < size - 8; i++) {
      if (!isReserved[6][i]) {
        isReserved[6][i] = true;
        matrix.setModule(6, i, i % 2 == 0);
      }
      if (!isReserved[i][6]) {
        isReserved[i][6] = true;
        matrix.setModule(i, 6, i % 2 == 0);
      }
    }

    // Always dark module at (size - 8, 8)
    isReserved[size - 8][8] = true;
    matrix.setModule(size - 8, 8, true);

    // Reserve Format Info Areas
    for (int i = 0; i <= 8; i++) {
      if (i < size) {
        isReserved[8][i] = true;
        isReserved[i][8] = true;
      }
    }
    for (int i = size - 8; i < size; i++) {
      isReserved[8][i] = true;
      isReserved[i][8] = true;
    }

    // 4. Encode Data & EC
    final bytes = text.codeUnits;
    final List<int> bits = [];

    // Mode: Byte mode (0100)
    bits.addAll([0, 1, 0, 0]);

    // Count (8 bits)
    int len = bytes.length.clamp(0, 44);
    for (int i = 7; i >= 0; i--) {
      bits.add((len >> i) & 1);
    }

    // Bytes
    for (int i = 0; i < len; i++) {
      int b = bytes[i];
      for (int j = 7; j >= 0; j--) {
        bits.add((b >> j) & 1);
      }
    }

    // Terminator (4 zeroes)
    for (int i = 0; i < 4; i++) {
      bits.add(0);
    }

    // Align to byte boundary
    while (bits.length % 8 != 0) {
      bits.add(0);
    }

    // Convert bits to data bytes
    List<int> dataBytes = [];
    for (int i = 0; i < bits.length; i += 8) {
      int byteVal = 0;
      for (int j = 0; j < 8; j++) {
        byteVal = (byteVal << 1) | bits[i + j];
      }
      dataBytes.add(byteVal);
    }

    // Pad data bytes up to 55 codewords
    const int maxDataBytes = 55;
    const padBytes = [0xEC, 0x11];
    int padIdx = 0;
    while (dataBytes.length < maxDataBytes) {
      dataBytes.add(padBytes[padIdx % 2]);
      padIdx++;
    }

    // EC Bytes (15 codewords for V3-L)
    final ecBytes = _generateEcBytes(dataBytes, 15);
    final allCodewords = [...dataBytes, ...ecBytes];

    // Flatten to bits
    final List<bool> allBits = [];
    for (int cw in allCodewords) {
      for (int b = 7; b >= 0; b--) {
        allBits.add(((cw >> b) & 1) == 1);
      }
    }

    // 5. Place Bits in Zigzag Order
    int bitIndex = 0;
    int dir = -1; // -1 = up, 1 = down
    int col = size - 1;

    while (col > 0) {
      if (col == 6) col--; // Skip timing column
      int row = (dir == -1) ? size - 1 : 0;

      while (row >= 0 && row < size) {
        for (int c = col; c > col - 2; c--) {
          if (!isReserved[row][c]) {
            bool val = false;
            if (bitIndex < allBits.length) {
              val = allBits[bitIndex++];
            }
            // Apply Mask Pattern 0: (row + col) % 2 == 0
            if ((row + c) % 2 == 0) {
              val = !val;
            }
            matrix.setModule(row, c, val);
          }
        }
        row += dir;
      }
      dir = -dir;
      col -= 2;
    }

    // 6. Write Format Info (Level L, Mask 0 -> Format Bits: 010001111101011 XOR 101010000010010 = 111011111111001)
    const formatBits = [true, true, true, false, true, true, true, true, true, true, true, true, false, false, true];

    // Top-left
    for (int i = 0; i < 6; i++) matrix.setModule(8, i, formatBits[i]);
    matrix.setModule(8, 7, formatBits[6]);
    matrix.setModule(8, 8, formatBits[7]);
    matrix.setModule(7, 8, formatBits[8]);
    for (int i = 0; i < 6; i++) matrix.setModule(5 - i, 8, formatBits[9 + i]);

    // Bottom-left / Top-right
    for (int i = 0; i < 7; i++) matrix.setModule(size - 1 - i, 8, formatBits[i]);
    for (int i = 0; i < 8; i++) matrix.setModule(8, size - 8 + i, formatBits[7 + i]);

    return matrix;
  }
}

/// Painter to draw [QrMatrix] cleanly onto Canvas.
class QrCodePainter extends CustomPainter {
  final QrMatrix matrix;
  final Color darkColor;
  final Color lightColor;

  QrCodePainter({
    required this.matrix,
    this.darkColor = const Color(0xFF1E1E2E),
    this.lightColor = Colors.white,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double moduleSize = size.width / matrix.size;
    final paintDark = Paint()
      ..color = darkColor
      ..style = PaintingStyle.fill;

    final paintLight = Paint()
      ..color = lightColor
      ..style = PaintingStyle.fill;

    // Background
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(16),
      ),
      paintLight,
    );

    // Modules
    for (int r = 0; r < matrix.size; r++) {
      for (int c = 0; c < matrix.size; c++) {
        if (matrix.getModule(r, c)) {
          final rect = Rect.fromLTWH(
            c * moduleSize,
            r * moduleSize,
            moduleSize,
            moduleSize,
          );
          canvas.drawRect(rect, paintDark);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant QrCodePainter oldDelegate) {
    return oldDelegate.matrix != matrix ||
        oldDelegate.darkColor != darkColor ||
        oldDelegate.lightColor != lightColor;
  }
}
