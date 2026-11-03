import 'dart:math' as math;
import 'package:flutter/material.dart';

class SoundWavesSimulationScreen extends StatefulWidget {
  const SoundWavesSimulationScreen({super.key});

  @override
  State<SoundWavesSimulationScreen> createState() =>
      _SoundWavesSimulationScreenState();
}

class _SoundWavesSimulationScreenState
    extends State<SoundWavesSimulationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  double frequency = 4.0;
  double amplitude = 0.65;
  bool running = true;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void reset() {
    setState(() {
      frequency = 4.0;
      amplitude = 0.65;
      running = true;
    });
    _controller.repeat();
  }

  @override
  Widget build(BuildContext context) {
    final double wavelength = 340 / (frequency * 100);
    final double waveSpeed = frequency * wavelength * 100;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sound & Waves Lab'),
        actions: [
          IconButton(
            onPressed: reset,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _infoCard(
                  'Sound Wave',
                  'Change frequency and amplitude to observe how a wave changes.',
                ),
                const SizedBox(height: 16),
                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: CustomPaint(
                    painter: _WavePainter(
                      phase: _controller.value * math.pi * 2,
                      frequency: frequency,
                      amplitude: amplitude,
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
                const SizedBox(height: 16),
                _valueCard('Frequency', '${frequency.toStringAsFixed(1)} Hz'),
                Slider(
                  value: frequency,
                  min: 1,
                  max: 10,
                  divisions: 18,
                  label: '${frequency.toStringAsFixed(1)} Hz',
                  onChanged: (v) => setState(() => frequency = v),
                ),
                _valueCard(
                  'Amplitude',
                  '${(amplitude * 100).toStringAsFixed(0)}%',
                ),
                Slider(
                  value: amplitude,
                  min: 0.1,
                  max: 1,
                  divisions: 18,
                  label: '${(amplitude * 100).toStringAsFixed(0)}%',
                  onChanged: (v) => setState(() => amplitude = v),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          setState(() => running = !running);
                          if (running) {
                            _controller.repeat();
                          } else {
                            _controller.stop();
                          }
                        },
                        icon: Icon(
                          running ? Icons.pause : Icons.play_arrow,
                        ),
                        label: Text(running ? 'Pause' : 'Start'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _resultCard(
                  'Wave Speed',
                  '${waveSpeed.toStringAsFixed(1)} m/s',
                ),
                _resultCard(
                  'Approx. Wavelength',
                  '${wavelength.toStringAsFixed(2)} m',
                ),
                _infoCard(
                  'What to observe',
                  'Higher frequency produces more waves in the same distance. '
                      'Higher amplitude makes the wave taller but does not '
                      'increase its speed in the same medium.',
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _infoCard(String title, String text) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(text),
          ],
        ),
      ),
    );
  }

  Widget _valueCard(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _resultCard(String title, String value) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  final double phase;
  final double frequency;
  final double amplitude;

  _WavePainter({
    required this.phase,
    required this.frequency,
    required this.amplitude,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final axisPaint = Paint()
      ..strokeWidth = 1
      ..color = Colors.grey;

    final wavePaint = Paint()
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..color = Colors.blue;

    final mid = size.height / 2;

    canvas.drawLine(
      Offset(0, mid),
      Offset(size.width, mid),
      axisPaint,
    );

    final path = Path();

    for (double x = 0; x <= size.width; x++) {
      final y = mid +
          math.sin(
                (x / size.width) * frequency * math.pi * 2 + phase,
              ) *
              size.height *
              0.35 *
              amplitude;

      if (x == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, wavePaint);

    final particlePaint = Paint()..color = Colors.orange;

    for (int i = 0; i < 14; i++) {
      final x = (i / 13) * size.width;
      canvas.drawCircle(
        Offset(x, mid),
        4,
        particlePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) => true;
}