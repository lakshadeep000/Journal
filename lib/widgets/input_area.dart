import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../services/spell_check_service.dart';
import 'spell_check_controller.dart';
import 'scribble_canvas.dart';

class InputArea extends StatefulWidget {
  final Function(String) onLogSubmitted;

  const InputArea({super.key, required this.onLogSubmitted});

  @override
  State<InputArea> createState() => _InputAreaState();
}

class _InputAreaState extends State<InputArea> {
  final SpellCheckService _spellCheck = SpellCheckService();
  late final SpellCheckTextEditingController _textController;
  
  // Voice Input
  late stt.SpeechToText _speech;
  bool _isListening = false;
  
  // Scribble
  bool _isScribbling = false;

  @override
  void initState() {
    super.initState();
    _textController = SpellCheckTextEditingController(_spellCheck);
    _speech = stt.SpeechToText();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _submitLog(String text) {
    final corrected = _spellCheck.autoCorrect(text);
    if (corrected != text) {
      _textController.text = corrected;
    }
    widget.onLogSubmitted(corrected);
    _textController.clear();
  }

  Future<void> _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize(
        onStatus: (val) {
          if (val == 'done') {
            setState(() => _isListening = false);
            if (_textController.text.isNotEmpty) {
              _submitLog(_textController.text);
            }
          }
        },
        onError: (val) => print('onError: $val'),
      );
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          onResult: (val) => setState(() {
            _textController.text = val.recognizedWords;
          }),
        );
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
      if (_textController.text.isNotEmpty) {
        _submitLog(_textController.text);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: const Icon(Icons.keyboard),
                color: !_isScribbling && !_isListening ? Colors.white : Colors.grey,
                onPressed: () => setState(() => _isScribbling = false),
              ),
              IconButton(
                icon: Icon(_isListening ? Icons.mic : Icons.mic_none),
                color: _isListening ? Colors.redAccent : Colors.grey,
                onPressed: _listen,
              ),
              IconButton(
                icon: const Icon(Icons.draw),
                color: _isScribbling ? Colors.white : Colors.grey,
                onPressed: () => setState(() => _isScribbling = true),
              ),
            ],
          ),
        ),
        
        Expanded(
          child: _isScribbling 
            ? ScribbleCanvas(
                onCanvasSaved: (imageBytes) {
                  // TODO: Phase 3/4 - Run OCR on desktop/mobile
                  // For now, we just mock the result
                  _submitLog("Mocked text from scribble OCR");
                  setState(() => _isScribbling = false);
                },
              )
            : Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: _textController,
                  maxLines: null,
                  expands: true,
                  style: const TextStyle(fontSize: 18),
                  decoration: const InputDecoration(
                    hintText: 'What are you doing?',
                    border: InputBorder.none,
                  ),
                  onSubmitted: _submitLog,
                ),
              ),
        ),
        
        if (!_isScribbling)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Align(
              alignment: Alignment.centerRight,
              child: FloatingActionButton(
                onPressed: () => _submitLog(_textController.text),
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: const Icon(Icons.send),
              ),
            ),
          )
      ],
    );
  }
}
