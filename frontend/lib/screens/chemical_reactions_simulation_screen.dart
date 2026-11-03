import 'dart:math';
import 'package:flutter/material.dart';

class ChemicalReactionsSimulationScreen extends StatefulWidget {
  const ChemicalReactionsSimulationScreen({super.key});

  @override
  State<ChemicalReactionsSimulationScreen> createState() =>
      _ChemicalReactionsSimulationScreenState();
}

class _ChemicalReactionsSimulationScreenState
    extends State<ChemicalReactionsSimulationScreen> {
  String reactantA = 'Hydrochloric Acid';
  String reactantB = 'Sodium Hydroxide';
  String result = 'Choose two reactants and mix them.';
  String reactionType = '—';
  String observation = '—';
  double temperature = 25;
  bool mixing = false;

  final Map<String, String> formulas = {
    'Hydrochloric Acid': 'HCl',
    'Sodium Hydroxide': 'NaOH',
    'Sodium Carbonate': 'Na₂CO₃',
    'Calcium Chloride': 'CaCl₂',
    'Silver Nitrate': 'AgNO₃',
    'Copper Sulphate': 'CuSO₄',
    'Zinc': 'Zn',
    'Magnesium': 'Mg',
  };

  void mixChemicals() {
    setState(() {
      mixing = true;
      result = 'Reaction in progress...';

      if ((reactantA == 'Hydrochloric Acid' &&
              reactantB == 'Sodium Hydroxide') ||
          (reactantB == 'Hydrochloric Acid' &&
              reactantA == 'Sodium Hydroxide')) {
        reactionType = 'Neutralisation';
        observation = 'Solution becomes warmer.';
        temperature = 32;
        result = 'HCl + NaOH → NaCl + H₂O';
      } else if ((reactantA == 'Sodium Carbonate' &&
              reactantB == 'Hydrochloric Acid') ||
          (reactantB == 'Sodium Carbonate' &&
              reactantA == 'Hydrochloric Acid')) {
        reactionType = 'Gas Evolution';
        observation = 'Bubbles of carbon dioxide are produced.';
        temperature = 27;
        result = 'Na₂CO₃ + 2HCl → 2NaCl + H₂O + CO₂';
      } else if ((reactantA == 'Silver Nitrate' &&
              reactantB == 'Sodium Chloride') ||
          (reactantB == 'Silver Nitrate' &&
              reactantA == 'Sodium Chloride')) {
        reactionType = 'Precipitation';
        observation = 'A white precipitate forms.';
        temperature = 25;
        result = 'AgNO₃ + NaCl → AgCl↓ + NaNO₃';
      } else if ((reactantA == 'Zinc' &&
              reactantB == 'Hydrochloric Acid') ||
          (reactantB == 'Zinc' &&
              reactantA == 'Hydrochloric Acid')) {
        reactionType = 'Displacement';
        observation = 'Hydrogen gas bubbles are released.';
        temperature = 29;
        result = 'Zn + 2HCl → ZnCl₂ + H₂↑';
      } else if ((reactantA == 'Magnesium' &&
              reactantB == 'Hydrochloric Acid') ||
          (reactantB == 'Magnesium' &&
              reactantA == 'Hydrochloric Acid')) {
        reactionType = 'Displacement';
        observation = 'Rapid gas evolution and heat release.';
        temperature = 35;
        result = 'Mg + 2HCl → MgCl₂ + H₂↑';
      } else {
        reactionType = 'No major reaction';
        observation = 'No obvious visible change.';
        temperature = 25;
        result = 'No significant reaction observed.';
      }

      Future.delayed(const Duration(milliseconds: 700), () {
        if (mounted) {
          setState(() => mixing = false);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chemical Reactions Lab'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _infoCard(),
            const SizedBox(height: 16),
            _chemicalSelector(
              'Reactant A',
              reactantA,
              (value) => setState(() => reactantA = value!),
            ),
            const SizedBox(height: 12),
            _chemicalSelector(
              'Reactant B',
              reactantB,
              (value) => setState(() => reactantB = value!),
            ),
            const SizedBox(height: 20),
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              height: 190,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: mixing
                      ? [
                          Colors.orange.shade200,
                          Colors.red.shade200,
                        ]
                      : [
                          Colors.blue.shade100,
                          Colors.cyan.shade100,
                        ],
                ),
              ),
              child: CustomPaint(
                painter: _ReactionPainter(
                  mixing: mixing,
                  precipitation: reactionType == 'Precipitation',
                  gas: observation.contains('bubbles') ||
                      observation.contains('gas'),
                ),
                child: Center(
                  child: Text(
                    mixing ? 'MIXING...' : 'REACTION CHAMBER',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: mixChemicals,
              icon: const Icon(Icons.science),
              label: const Text('MIX REACTANTS'),
            ),
            const SizedBox(height: 20),
            _resultCard(),
          ],
        ),
      ),
    );
  }

  Widget _infoCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.science, size: 42),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                'Experiment freely by selecting two substances and observing the reaction.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chemicalSelector(
    String title,
    String value,
    ValueChanged<String?> onChanged,
  ) {
    final items = formulas.keys.toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: DropdownButtonFormField<String>(
          initialValue: value,
          decoration: InputDecoration(
            labelText: title,
            border: const OutlineInputBorder(),
          ),
          items: items
              .map(
                (chemical) => DropdownMenuItem(
                  value: chemical,
                  child: Text('$chemical (${formulas[chemical]})'),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _resultCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Experiment Result',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text('Equation: $result'),
            const SizedBox(height: 8),
            Text('Reaction type: $reactionType'),
            const SizedBox(height: 8),
            Text('Observation: $observation'),
            const SizedBox(height: 8),
            Text('Temperature: ${temperature.toStringAsFixed(0)} °C'),
          ],
        ),
      ),
    );
  }
}

class _ReactionPainter extends CustomPainter {
  final bool mixing;
  final bool precipitation;
  final bool gas;

  _ReactionPainter({
    required this.mixing,
    required this.precipitation,
    required this.gas,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final liquidPaint = Paint()
      ..color = Colors.blue.withAlpha(90)
      ..style = PaintingStyle.fill;

    final beaker = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height / 2 + 20),
        width: 180,
        height: 110,
      ),
      const Radius.circular(18),
    );

    canvas.drawRRect(beaker, liquidPaint);

    if (gas) {
      final bubblePaint = Paint()..color = Colors.white.withAlpha(180);

      for (int i = 0; i < 12; i++) {
        final x = size.width / 2 - 70 + (i * 23) % 140;
        final y = size.height / 2 + 15 - (i * 17) % 70;
        canvas.drawCircle(Offset(x, y), 5, bubblePaint);
      }
    }

    if (precipitation) {
      final precipitatePaint = Paint()..color = Colors.white;

      for (int i = 0; i < 25; i++) {
        final x = size.width / 2 - 75 + Random(i).nextDouble() * 150;
        final y = size.height / 2 + 50 + Random(i + 20).nextDouble() * 25;
        canvas.drawCircle(Offset(x, y), 2.5, precipitatePaint);
      }
    }

    if (mixing) {
      final arcPaint = Paint()
        ..color = Colors.orange
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4;

      canvas.drawArc(
        Rect.fromCenter(
          center: Offset(size.width / 2, size.height / 2 + 20),
          width: 100,
          height: 70,
        ),
        0,
        pi,
        false,
        arcPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ReactionPainter oldDelegate) => true;
}