import 'package:flutter/material.dart';

class MetalsNonmetalsSimulationScreen extends StatefulWidget {
  const MetalsNonmetalsSimulationScreen({super.key});

  @override
  State<MetalsNonmetalsSimulationScreen> createState() =>
      _MetalsNonmetalsSimulationScreenState();
}

class _MetalsNonmetalsSimulationScreenState
    extends State<MetalsNonmetalsSimulationScreen> {
  String selectedMetal = 'Magnesium';
  String selectedReactant = 'Oxygen';
  String result = 'Choose a metal and a reactant.';

  final Map<String, Map<String, String>> reactions = {
    'Magnesium': {
      'Oxygen': '2Mg + O₂ → 2MgO',
      'Water': 'Mg reacts slowly with hot water.',
      'Hydrochloric Acid': 'Mg + 2HCl → MgCl₂ + H₂↑',
    },
    'Zinc': {
      'Oxygen': '2Zn + O₂ → 2ZnO',
      'Water': 'Zinc does not react readily with cold water.',
      'Hydrochloric Acid': 'Zn + 2HCl → ZnCl₂ + H₂↑',
    },
    'Iron': {
      'Oxygen': 'Iron forms iron oxide in oxygen.',
      'Water': 'Iron rusts in the presence of air and moisture.',
      'Hydrochloric Acid': 'Fe + 2HCl → FeCl₂ + H₂↑',
    },
    'Copper': {
      'Oxygen': '2Cu + O₂ → 2CuO',
      'Water': 'Copper does not react with water.',
      'Hydrochloric Acid': 'No significant reaction.',
    },
  };

  void react() {
    setState(() {
      result = reactions[selectedMetal]![selectedReactant]!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Metals & Non-metals Lab'),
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
                    const Icon(Icons.hardware, size: 50),
                    const SizedBox(height: 10),
                    const Text(
                      'Reactivity Explorer',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Experiment with metals and different substances.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            DropdownButtonFormField<String>(
              initialValue: selectedMetal,
              decoration: const InputDecoration(
                labelText: 'Select Metal',
                border: OutlineInputBorder(),
              ),
              items: reactions.keys
                  .map(
                    (metal) => DropdownMenuItem(
                      value: metal,
                      child: Text(metal),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => selectedMetal = value);
                }
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: selectedReactant,
              decoration: const InputDecoration(
                labelText: 'React With',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Oxygen',
                  child: Text('Oxygen'),
                ),
                DropdownMenuItem(
                  value: 'Water',
                  child: Text('Water'),
                ),
                DropdownMenuItem(
                  value: 'Hydrochloric Acid',
                  child: Text('Hydrochloric Acid'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => selectedReactant = value);
                }
              },
            ),
            const SizedBox(height: 20),
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [
                    Colors.grey.shade300,
                    Colors.blueGrey.shade100,
                  ],
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.science,
                      size: 70,
                      color: Colors.blueGrey.shade700,
                    ),
                    Text(
                      '$selectedMetal + $selectedReactant',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: react,
              icon: const Icon(Icons.local_fire_department),
              label: const Text('START REACTION'),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Observation',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(result),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Physical Properties',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text('• Metals are generally lustrous.'),
                    Text('• Metals are generally malleable.'),
                    Text('• Metals are generally ductile.'),
                    Text('• Metals generally conduct heat and electricity.'),
                    Text('• Non-metals generally show opposite properties.'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}