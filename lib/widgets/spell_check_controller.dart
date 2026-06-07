import 'package:flutter/material.dart';
import '../services/spell_check_service.dart';

class SpellCheckTextEditingController extends TextEditingController {
  final SpellCheckService _spellCheck;

  SpellCheckTextEditingController(this._spellCheck);

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final text = this.text;
    if (text.isEmpty) return TextSpan(text: '', style: style);

    final spans = <TextSpan>[];
    final wordBuf = StringBuffer();
    final nonWordBuf = StringBuffer();

    void flushNonWord() {
      if (nonWordBuf.isNotEmpty) {
        spans.add(TextSpan(text: nonWordBuf.toString(), style: style));
        nonWordBuf.clear();
      }
    }

    void flushWord() {
      if (wordBuf.isNotEmpty) {
        final word = wordBuf.toString();
        final isMisspelled = !_spellCheck.isCorrect(word);
        spans.add(TextSpan(
          text: word,
          style: isMisspelled
              ? style?.copyWith(
                  color: Colors.red,
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.red,
                  decorationStyle: TextDecorationStyle.wavy,
                )
              : style,
        ));
        wordBuf.clear();
      }
    }

    for (var i = 0; i < text.length; i++) {
      final char = text[i];
      if (RegExp(r'[a-zA-Z]').hasMatch(char)) {
        flushNonWord();
        wordBuf.write(char);
      } else {
        flushWord();
        nonWordBuf.write(char);
      }
    }
    flushWord();
    flushNonWord();

    return TextSpan(children: spans, style: style);
  }
}
