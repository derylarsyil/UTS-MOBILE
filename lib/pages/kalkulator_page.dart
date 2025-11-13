import 'package:flutter/material.dart';
import 'dart:math';

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  String _display = '';

  void _append(String s) => setState(() => _display += s);
  void _clear() => setState(() => _display = '');
  void _backspace() {
    if (_display.isNotEmpty) {
      setState(() => _display = _display.substring(0, _display.length - 1));
    }
  }

  double? _evalExpression(String expr) {
    try {
      final sanitized = expr.replaceAll('×', '*').replaceAll('÷', '/');
      final tokens = _tokenize(sanitized);
      final rpn = _toRPN(tokens);
      return _evalRPN(rpn);
    } catch (_) {
      return null;
    }
  }

  List<String> _tokenize(String s) {
    final tokens = <String>[];
    var num = '';
    for (final ch in s.split('')) {
      if ('0123456789.'.contains(ch)) {
        num += ch;
      } else if ('+-*/()'.contains(ch)) {
        if (num.isNotEmpty) {
          tokens.add(num);
          num = '';
        }
        tokens.add(ch);
      } else if (ch == ' ') {
        // skip
      } else {
        throw Exception('invalid char');
      }
    }
    if (num.isNotEmpty) tokens.add(num);
    return tokens;
  }

  int _prec(String op) {
    if (op == '+' || op == '-') return 1;
    if (op == '*' || op == '/') return 2;
    return 0;
  }

  List<String> _toRPN(List<String> tokens) {
    final out = <String>[];
    final ops = <String>[];
    for (var t in tokens) {
      if (double.tryParse(t) != null) {
        out.add(t);
      } else if ('+-*/'.contains(t)) {
        // ← tambahkan kurung kurawal supaya aman & hilang warning
        while (ops.isNotEmpty && _prec(ops.last) >= _prec(t)) {
          out.add(ops.removeLast());
        }
        ops.add(t);
      } else if (t == '(') {
        ops.add(t);
      } else if (t == ')') {
        while (ops.isNotEmpty && ops.last != '(') {
          out.add(ops.removeLast());
        }
        if (ops.isNotEmpty && ops.last == '(') ops.removeLast();
      }
    }
    while (ops.isNotEmpty) {
      out.add(ops.removeLast());
    }
    return out;
  }

  double _evalRPN(List<String> rpn) {
    final stack = <double>[];
    for (var t in rpn) {
      final v = double.tryParse(t);
      if (v != null) {
        stack.add(v);
      } else {
        final b = stack.removeLast();
        final a = stack.removeLast();
        switch (t) {
          case '+':
            stack.add(a + b);
            break;
          case '-':
            stack.add(a - b);
            break;
          case '*':
            stack.add(a * b);
            break;
          case '/':
            stack.add(a / b);
            break;
          default:
            throw Exception('Unknown op');
        }
      }
    }
    return stack.isNotEmpty ? stack.last : 0;
  }

  void _calculate() {
    if (_display.isEmpty) return;
    try {
      if (_display.endsWith('^2')) {
        final numStr = _display.substring(0, _display.length - 2);
        final val = double.parse(numStr);
        setState(() => _display = (val * val).toString());
        return;
      } else if (_display.startsWith('√')) {
        final numStr = _display.substring(1);
        final val = double.parse(numStr);
        setState(() => _display = sqrt(val).toString());
        return;
      }

      final res = _evalExpression(_display);
      if (res == null || res.isNaN || res.isInfinite) {
        _showError();
      } else {
        setState(() => _display = res.toString());
      }
    } catch (_) {
      _showError();
    }
  }

  void _showError() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Ekspresi tidak valid')));
  }

  // hilangkan parameter color yang tidak dipakai
  Widget _button(String text, {double flex = 1}) {
    return Expanded(
      flex: flex.toInt(),
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: () {
            if (text == 'C') {
              _clear();
            } else if (text == '⌫') {
              _backspace();
            } else if (text == '=') {
              _calculate();
            } else if (text == 'x²') {
              _append('^2');
            } else if (text == '√') {
              _append('√');
            } else {
              _append(text);
            }
          },
          child: Text(text, style: const TextStyle(fontSize: 20)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.grey[200],
            child: Align(
              alignment: Alignment.centerRight,
              child: SingleChildScrollView(
                reverse: true,
                child: Text(_display, style: const TextStyle(fontSize: 28)),
              ),
            ),
          ),
        ),
        Column(
          children: [
            Row(children: [_button('7'), _button('8'), _button('9'), _button('/')]),
            Row(children: [_button('4'), _button('5'), _button('6'), _button('*')]),
            Row(children: [_button('1'), _button('2'), _button('3'), _button('-')]),
            Row(children: [_button('0'), _button('.'), _button('='), _button('+')]),
            Row(children: [_button('C'), _button('⌫'), _button('x²'), _button('√')]),
          ],
        ),
      ],
    );
  }
}
