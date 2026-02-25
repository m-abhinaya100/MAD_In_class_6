import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  static const int _maxLaunchValue = 100;

  int _counter = 0;
  bool _hasShownLiftoffDialog = false;

  /// Returns status color: Red at 0, Orange 1–50, Green above 50.
  Color _statusColor() {
    if (_counter == 0) return Colors.red;
    if (_counter <= 50) return Colors.orange;
    return Colors.green;
  }

  void _increment() {
    setState(() {
      if (_counter < _maxLaunchValue) {
        _counter++;
        if (_counter == _maxLaunchValue) _maybeShowLiftoffDialog();
      }
    });
  }

  void _decrement() {
    setState(() {
      if (_counter > 0) _counter--;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
      _hasShownLiftoffDialog = false;
    });
  }

  void _maybeShowLiftoffDialog() {
    if (_hasShownLiftoffDialog) return;
    _hasShownLiftoffDialog = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Launch Successful!'),
          content: const Text(
            'LIFTOFF! Mission control confirms successful launch. Great work, cadet!',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = _statusColor();
    final isLiftoff = _counter >= _maxLaunchValue;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rocket Launch Controller'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                isLiftoff ? 'LIFTOFF!' : '$_counter',
                style: TextStyle(
                  fontSize: 50.0,
                  color: color == Colors.orange ? Colors.black87 : Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Slider(
            min: 0,
            max: _maxLaunchValue.toDouble(),
            value: _counter.clamp(0, _maxLaunchValue).toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.round().clamp(0, _maxLaunchValue);
                if (_counter == _maxLaunchValue) _maybeShowLiftoffDialog();
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _counter < _maxLaunchValue ? _increment : null,
                icon: const Icon(Icons.rocket_launch),
                label: const Text('Ignite'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton.icon(
                onPressed: _counter > 0 ? _decrement : null,
                icon: const Icon(Icons.remove),
                label: const Text('Decrement'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.black87,
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton.icon(
                onPressed: _counter != 0 ? _reset : null,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
