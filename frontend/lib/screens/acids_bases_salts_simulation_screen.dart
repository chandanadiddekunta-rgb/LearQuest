import 'package:flutter/material.dart';

class AcidsBasesSaltsSimulationScreen extends StatefulWidget {
  const AcidsBasesSaltsSimulationScreen({super.key});

  @override
  State<AcidsBasesSaltsSimulationScreen> createState() =>
      _AcidsBasesSaltsSimulationScreenState();
}

class _AcidsBasesSaltsSimulationScreenState
    extends State<AcidsBasesSaltsSimulationScreen> {
  double ph = 7;

  String get substance {
    if (ph < 2) return 'Strong Acid';
    if (ph < 5) return 'Weak Acid';
    if (ph < 6.5) return 'Mildly Acidic';
    if (ph <= 7.5) return 'Neutral';
    if (ph <= 10) return 'Mildly Basic';
    if (ph <= 12) return 'Weak Base';
    return 'Strong Base';
  }

  Color get indicatorColor {
    if (ph < 3) return Colors.red;
    if (ph < 5) return Colors.orange;
    if (ph < 7) return Colors.yellow;
    if (ph <= 8) return Colors.green;
    if (ph <= 10) return Colors.blue;
    return Colors.purple;
  }

  void neutralise() {
    setState(() {
      ph = 7;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Acids, Bases & Salts Lab'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    const Icon(Icons.colorize, size: 48),
                    const SizedBox(height: 10),
                    const Text(
                      'Interactive pH Explorer',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Move the slider and observe how the indicator changes.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 25),
                    Text(
                      'pH ${ph.toStringAsFixed(1)}',
                      style: const TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Slider(
              value: ph,
              min: 0,
              max: 14,
              divisions: 140,
              label: ph.toStringAsFixed(1),
              onChanged: (value) {
                setState(() => ph = value);
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('0\nAcid'),
                Text('7\nNeutral'),
                Text('14\nBase'),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              height: 170,
              width: double.infinity,
              decoration: BoxDecoration(
                color: indicatorColor,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Center(
                child: Text(
                  substance,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: ListTile(
                leading: const Icon(Icons.science),
                title: const Text('Indicator observation'),
                subtitle: Text(
                  'Universal indicator colour: ${_colourName()}',
                ),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: neutralise,
              icon: const Icon(Icons.merge_type),
              label: const Text('ADD BASE / NEUTRALISE'),
            ),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Neutralisation',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Acid + Base → Salt + Water',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Example:\nHCl + NaOH → NaCl + H₂O',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _colourName() {
    if (ph < 3) return 'Red';
    if (ph < 5) return 'Orange';
    if (ph < 7) return 'Yellow';
    if (ph <= 8) return 'Green';
    if (ph <= 10) return 'Blue';
    return 'Purple';
  }
}