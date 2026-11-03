import 'package:flutter/material.dart';

class SeparationMixturesSimulationScreen extends StatefulWidget {
  const SeparationMixturesSimulationScreen({super.key});

  @override
  State<SeparationMixturesSimulationScreen> createState() =>
      _SeparationMixturesSimulationScreenState();
}

class _SeparationMixturesSimulationScreenState
    extends State<SeparationMixturesSimulationScreen> {
  String mixture = 'Sand + Water';
  String method = 'Filtration';
  String result = 'Select a mixture and separation method.';

  final Map<String, List<String>> recommendedMethods = {
    'Sand + Water': ['Filtration', 'Evaporation'],
    'Salt + Water': ['Evaporation', 'Distillation'],
    'Iron + Sand': ['Magnetic Separation'],
    'Ink + Water': ['Chromatography'],
    'Alcohol + Water': ['Distillation'],
  };

  void separate() {
    setState(() {
      if (recommendedMethods[mixture]!.contains(method)) {
        switch (method) {
          case 'Filtration':
            result =
                'Solid sand remains on the filter while water passes through.';
            break;
          case 'Evaporation':
            result =
                'Water evaporates and the dissolved salt remains behind.';
            break;
          case 'Distillation':
            result =
                'The liquid with the lower boiling point vaporises and is condensed.';
            break;
          case 'Magnetic Separation':
            result = 'The magnet attracts the iron particles.';
            break;
          case 'Chromatography':
            result =
                'Different coloured substances travel different distances.';
            break;
        }
      } else {
        result =
            'This method is not the most suitable method for this mixture.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Separation of Mixtures Lab'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: const [
                    Icon(Icons.filter_alt, size: 50),
                    SizedBox(height: 10),
                    Text(
                      'Separation Lab',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Choose a mixture and try different separation techniques.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            DropdownButtonFormField<String>(
              initialValue: mixture,
              decoration: const InputDecoration(
                labelText: 'Mixture',
                border: OutlineInputBorder(),
              ),
              items: recommendedMethods.keys
                  .map(
                    (item) => DropdownMenuItem(
                      value: item,
                      child: Text(item),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => mixture = value);
                }
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: method,
              decoration: const InputDecoration(
                labelText: 'Separation Method',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Filtration',
                  child: Text('Filtration'),
                ),
                DropdownMenuItem(
                  value: 'Evaporation',
                  child: Text('Evaporation'),
                ),
                DropdownMenuItem(
                  value: 'Distillation',
                  child: Text('Distillation'),
                ),
                DropdownMenuItem(
                  value: 'Magnetic Separation',
                  child: Text('Magnetic Separation'),
                ),
                DropdownMenuItem(
                  value: 'Chromatography',
                  child: Text('Chromatography'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => method = value);
                }
              },
            ),
            const SizedBox(height: 24),
            _labAnimation(),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: separate,
              icon: const Icon(Icons.play_arrow),
              label: const Text('RUN EXPERIMENT'),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Result',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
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
                      'Methods',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text('• Filtration — separates insoluble solids.'),
                    Text('• Evaporation — recovers dissolved solids.'),
                    Text('• Distillation — separates liquids by boiling point.'),
                    Text('• Magnetic separation — separates magnetic materials.'),
                    Text('• Chromatography — separates dissolved substances.'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _labAnimation() {
    IconData icon;

    switch (method) {
      case 'Filtration':
        icon = Icons.filter_alt;
        break;
      case 'Evaporation':
        icon = Icons.wb_sunny;
        break;
      case 'Distillation':
        icon = Icons.science;
        break;
      case 'Magnetic Separation':
        icon = Icons.download;
        break;
      case 'Chromatography':
        icon = Icons.water_drop;
        break;
      default:
        icon = Icons.science;
    }

    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.indigo.shade50,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 75,
              color: Colors.indigo,
            ),
            const SizedBox(height: 10),
            Text(
              method,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}