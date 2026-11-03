import 'dart:math';
import 'package:flutter/material.dart';

class CarbonCompoundsSimulationScreen extends StatefulWidget {
  const CarbonCompoundsSimulationScreen({super.key});

  @override
  State<CarbonCompoundsSimulationScreen> createState() =>
      _CarbonCompoundsSimulationScreenState();
}

class _CarbonCompoundsSimulationScreenState
    extends State<CarbonCompoundsSimulationScreen> {
  int carbonAtoms = 4;
  String bondType = 'Single';
  String functionalGroup = 'None';

  String get formula {
    if (functionalGroup == 'Alcohol') {
      return 'C${carbonAtoms}H${carbonAtoms * 2 + 1}OH';
    }

    if (functionalGroup == 'Carboxylic Acid') {
      return 'C${carbonAtoms}H${max(1, carbonAtoms * 2 - 1)}COOH';
    }

    if (bondType == 'Double') {
      return 'C${carbonAtoms}H${carbonAtoms * 2}';
    }

    if (bondType == 'Triple') {
      return 'C${carbonAtoms}H${carbonAtoms * 2 - 2}';
    }

    return 'C${carbonAtoms}H${carbonAtoms * 2 + 2}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carbon Compounds Lab'),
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
                    Icon(Icons.account_tree, size: 50),
                    SizedBox(height: 10),
                    Text(
                      'Carbon Chain Builder',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Build carbon chains and experiment with different bonds and functional groups.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Carbon atoms: $carbonAtoms',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Slider(
                      value: carbonAtoms.toDouble(),
                      min: 1,
                      max: 8,
                      divisions: 7,
                      label: '$carbonAtoms',
                      onChanged: (value) {
                        setState(() => carbonAtoms = value.round());
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: bondType,
              decoration: const InputDecoration(
                labelText: 'Bond Type',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Single',
                  child: Text('Single Bond'),
                ),
                DropdownMenuItem(
                  value: 'Double',
                  child: Text('Double Bond'),
                ),
                DropdownMenuItem(
                  value: 'Triple',
                  child: Text('Triple Bond'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => bondType = value);
                }
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: functionalGroup,
              decoration: const InputDecoration(
                labelText: 'Functional Group',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'None',
                  child: Text('None'),
                ),
                DropdownMenuItem(
                  value: 'Alcohol',
                  child: Text('Alcohol –OH'),
                ),
                DropdownMenuItem(
                  value: 'Carboxylic Acid',
                  child: Text('Carboxylic Acid –COOH'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => functionalGroup = value);
                }
              },
            ),
            const SizedBox(height: 24),
            _buildMolecule(),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'Molecular Formula',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      formula,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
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

  Widget _buildMolecule() {
    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.blueGrey.shade50,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: Row(
            children: List.generate(
              carbonAtoms,
              (index) {
                return Row(
                  children: [
                    _atom('C'),
                    if (index < carbonAtoms - 1)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Text(
                          bondType == 'Single'
                              ? '—'
                              : bondType == 'Double'
                                  ? '='
                                  : '≡',
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _atom(String text) {
    return Container(
      width: 55,
      height: 55,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black87,
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}