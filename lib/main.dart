import 'dart:math';

import 'package:flutter/material.dart';

void main() => runApp(const DecisionApp());

class DecisionApp extends StatelessWidget {
  const DecisionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Decide',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const DecisionPage(),
    );
  }
}

class DecisionPage extends StatefulWidget {
  const DecisionPage({super.key});

  @override
  State<DecisionPage> createState() => _DecisionPageState();
}

class _DecisionPageState extends State<DecisionPage> {
  final _controller = TextEditingController();
  final _random = Random();
  final List<String> _options = [];

  String? _result;
  String _message = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addOption() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      setState(() => _message = 'Type an option first.');
      return;
    }
    setState(() {
      _options.add(text);
      _result = null;
      _message = '';
    });
    _controller.clear();
  }

  void _removeOption(int index) {
    setState(() {
      _options.removeAt(index);
      _result = null;
    });
  }

  void _decide() {
    if (_options.length < 2) {
      setState(() => _message = 'Add at least 2 options to decide.');
      return;
    }
    setState(() {
      _result = _options[_random.nextInt(_options.length)];
      _message = '';
    });
  }

  void _clearAll() {
    setState(() {
      _options.clear();
      _result = null;
      _message = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Decide')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                TextField(
                  controller: _controller,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _addOption(),
                  decoration: InputDecoration(
                    labelText: 'Add an option',
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.add),
                      tooltip: 'Add',
                      onPressed: _addOption,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (_options.isEmpty)
                  const Text(
                    'Your options will appear here.',
                    textAlign: TextAlign.center,
                  )
                else
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (var i = 0; i < _options.length; i++)
                        InputChip(
                          label: Text(_options[i]),
                          onDeleted: () => _removeOption(i),
                        ),
                    ],
                  ),
                if (_message.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text(
                      _message,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: colors.error),
                    ),
                  ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _decide,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Text('Decide for me', style: TextStyle(fontSize: 16)),
                  ),
                ),
                TextButton(
                  onPressed: _options.isEmpty ? null : _clearAll,
                  child: const Text('Clear all'),
                ),
                if (_result != null) ...[
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Go with',
                          style: TextStyle(color: colors.onPrimaryContainer),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _result!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w600,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}