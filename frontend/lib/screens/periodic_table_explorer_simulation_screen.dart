import 'package:flutter/material.dart';

class PeriodicTableExplorerSimulationScreen extends StatefulWidget {
  const PeriodicTableExplorerSimulationScreen({super.key});

  @override
  State<PeriodicTableExplorerSimulationScreen> createState() =>
      _PeriodicTableExplorerSimulationScreenState();
}

class _PeriodicTableExplorerSimulationScreenState
    extends State<PeriodicTableExplorerSimulationScreen> {
  String selected = 'H';

  final List<Map<String, dynamic>> elements = [
    {'symbol': 'H', 'name': 'Hydrogen', 'number': 1, 'type': 'Non-metal'},
    {'symbol': 'He', 'name': 'Helium', 'number': 2, 'type': 'Noble Gas'},
    {'symbol': 'Li', 'name': 'Lithium', 'number': 3, 'type': 'Metal'},
    {'symbol': 'Be', 'name': 'Beryllium', 'number': 4, 'type': 'Metal'},
    {'symbol': 'B', 'name': 'Boron', 'number': 5, 'type': 'Metalloid'},
    {'symbol': 'C', 'name': 'Carbon', 'number': 6, 'type': 'Non-metal'},
    {'symbol': 'N', 'name': 'Nitrogen', 'number': 7, 'type': 'Non-metal'},
    {'symbol': 'O', 'name': 'Oxygen', 'number': 8, 'type': 'Non-metal'},
    {'symbol': 'F', 'name': 'Fluorine', 'number': 9, 'type': 'Halogen'},
    {'symbol': 'Ne', 'name': 'Neon', 'number': 10, 'type': 'Noble Gas'},
    {'symbol': 'Na', 'name': 'Sodium', 'number': 11, 'type': 'Metal'},
    {'symbol': 'Mg', 'name': 'Magnesium', 'number': 12, 'type': 'Metal'},
    {'symbol': 'Al', 'name': 'Aluminium', 'number': 13, 'type': 'Metal'},
    {'symbol': 'Si', 'name': 'Silicon', 'number': 14, 'type': 'Metalloid'},
    {'symbol': 'P', 'name': 'Phosphorus', 'number': 15, 'type': 'Non-metal'},
    {'symbol': 'S', 'name': 'Sulfur', 'number': 16, 'type': 'Non-metal'},
    {'symbol': 'Cl', 'name': 'Chlorine', 'number': 17, 'type': 'Halogen'},
    {'symbol': 'Ar', 'name': 'Argon', 'number': 18, 'type': 'Noble Gas'},
    {'symbol': 'K', 'name': 'Potassium', 'number': 19, 'type': 'Metal'},
    {'symbol': 'Ca', 'name': 'Calcium', 'number': 20, 'type': 'Metal'},
  ];

  Map<String, dynamic> get selectedElement =>
      elements.firstWhere((e) => e['symbol'] == selected);

  Color tileColor(String type) {
    switch (type) {
      case 'Metal':
        return Colors.blue.shade200;
      case 'Non-metal':
        return Colors.green.shade200;
      case 'Noble Gas':
        return Colors.purple.shade200;
      case 'Halogen':
        return Colors.orange.shade200;
      case 'Metalloid':
        return Colors.yellow.shade300;
      default:
        return Colors.grey.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Periodic Table Explorer'),
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.9,
              ),
              itemCount: elements.length,
              itemBuilder: (context, index) {
                final element = elements[index];

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selected = element['symbol'];
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: tileColor(element['type']),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selected == element['symbol']
                            ? Colors.black
                            : Colors.transparent,
                        width: 3,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${element['number']}',
                          style: const TextStyle(fontSize: 11),
                        ),
                        Text(
                          element['symbol'],
                          style: const TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          element['name'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          _detailsPanel(),
        ],
      ),
    );
  }

  Widget _detailsPanel() {
    final e = selectedElement;

    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: tileColor(e['type']),
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.center,
              child: Text(
                e['symbol'],
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    e['name'],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('Atomic number: ${e['number']}'),
                  Text('Classification: ${e['type']}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}