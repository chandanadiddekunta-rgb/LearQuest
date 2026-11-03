import 'package:flutter/material.dart';

import '../widgets/simulation_game_wrapper.dart';

// Physics
import 'circuit_simulation_screen.dart';
import 'magnetic_field_simulation_screen.dart';
import 'light_reflection_simulation_screen.dart';
import 'motion_forces_simulation_screen.dart';
import 'sound_waves_simulation_screen.dart';
import 'refraction_lenses_simulation_screen.dart';
import 'human_eye_simulation_screen.dart';
import 'electromagnetic_induction_simulation_screen.dart';
import 'heat_energy_simulation_screen.dart';
import 'gravitation_simulation_screen.dart';
import 'work_energy_power_simulation_screen.dart';
import 'pressure_buoyancy_simulation_screen.dart';

// Biology
import 'cell_explorer_simulation_screen.dart';
import 'life_processes_simulation_screen.dart';
import 'respiration_simulation_screen.dart';
import 'circulation_simulation_screen.dart';
import 'nervous_system_simulation_screen.dart';
import 'plant_coordination_simulation_screen.dart';
import 'reproduction_simulation_screen.dart';
import 'heredity_evolution_simulation_screen.dart';
import 'ecosystem_simulation_screen.dart';
import 'environmental_management_simulation_screen.dart';

// Chemistry
import 'chemical_reactions_simulation_screen.dart';
import 'acids_bases_salts_simulation_screen.dart';
import 'metals_nonmetals_simulation_screen.dart';
import 'carbon_compounds_simulation_screen.dart';
import 'periodic_table_explorer_simulation_screen.dart';
import 'separation_mixtures_simulation_screen.dart';

class GameZoneScreen extends StatefulWidget {
  const GameZoneScreen({super.key});

  @override
  State<GameZoneScreen> createState() => _GameZoneScreenState();
}

class _GameZoneScreenState extends State<GameZoneScreen> {
  int _selectedSubject = 0;

  final List<_GameSubject> _subjects = const [
    _GameSubject(
      name: 'Physics',
      subtitle: 'Explore forces, energy & electricity',
      icon: Icons.bolt_rounded,
      color: Color(0xFF4F46E5),
    ),
    _GameSubject(
      name: 'Biology',
      subtitle: 'Discover life & living systems',
      icon: Icons.biotech_rounded,
      color: Color(0xFF059669),
    ),
    _GameSubject(
      name: 'Chemistry',
      subtitle: 'Experiment with matter & reactions',
      icon: Icons.science_rounded,
      color: Color(0xFFEA580C),
    ),
  ];

  final List<_SimulationGame> _physicsGames = const [
    _SimulationGame(
      title: 'Electricity & Circuit Builder',
      description: 'Build circuits and explore current, voltage and resistance.',
      icon: Icons.electrical_services_rounded,
      color: Color(0xFF4F46E5),
      builder: _buildCircuit,
    ),
    _SimulationGame(
      title: 'Magnetic Field Explorer',
      description: 'Explore magnetic fields around magnets and current-carrying wires.',
      icon: Icons.radio_button_checked_rounded,
      color: Color(0xFF4338CA),
      builder: _buildMagneticField,
    ),
    _SimulationGame(
      title: 'Light Reflection Lab',
      description: 'Investigate reflection using mirrors and light rays.',
      icon: Icons.wb_sunny_rounded,
      color: Color(0xFFF59E0B),
      builder: _buildLightReflection,
    ),
    _SimulationGame(
      title: 'Motion & Forces Lab',
      description: 'Experiment with motion, force, acceleration and friction.',
      icon: Icons.speed_rounded,
      color: Color(0xFF2563EB),
      builder: _buildMotionForces,
    ),
    _SimulationGame(
      title: 'Sound Waves Explorer',
      description: 'Visualize sound waves, frequency, amplitude and pitch.',
      icon: Icons.graphic_eq_rounded,
      color: Color(0xFF7C3AED),
      builder: _buildSoundWaves,
    ),
    _SimulationGame(
      title: 'Refraction & Lenses Lab',
      description: 'Explore refraction and how lenses bend light.',
      icon: Icons.lens_blur_rounded,
      color: Color(0xFF0891B2),
      builder: _buildRefractionLenses,
    ),
    _SimulationGame(
      title: 'Human Eye Explorer',
      description: 'Explore the parts and working of the human eye.',
      icon: Icons.visibility_rounded,
      color: Color(0xFF0284C7),
      builder: _buildHumanEye,
    ),
    _SimulationGame(
      title: 'Electromagnetic Induction Lab',
      description: 'Discover how changing magnetic fields produce electricity.',
      icon: Icons.bolt_rounded,
      color: Color(0xFF7C3AED),
      builder: _buildElectromagneticInduction,
    ),
    _SimulationGame(
      title: 'Heat & Energy Lab',
      description: 'Explore heat transfer, temperature and energy changes.',
      icon: Icons.local_fire_department_rounded,
      color: Color(0xFFDC2626),
      builder: _buildHeatEnergy,
    ),
    _SimulationGame(
      title: 'Gravitation Explorer',
      description: 'Investigate gravity, mass, weight and free fall.',
      icon: Icons.public_rounded,
      color: Color(0xFF4F46E5),
      builder: _buildGravitation,
    ),
    _SimulationGame(
      title: 'Work, Energy & Power Lab',
      description: 'Explore work, kinetic energy, potential energy and power.',
      icon: Icons.battery_charging_full_rounded,
      color: Color(0xFF059669),
      builder: _buildWorkEnergyPower,
    ),
    _SimulationGame(
      title: 'Pressure & Buoyancy Lab',
      description: 'Explore pressure, density and floating objects.',
      icon: Icons.water_rounded,
      color: Color(0xFF0284C7),
      builder: _buildPressureBuoyancy,
    ),
  ];

  final List<_SimulationGame> _biologyGames = const [
    _SimulationGame(
      title: 'Cell Explorer',
      description: 'Explore cell structures and their functions.',
      icon: Icons.grid_4x4_rounded,
      color: Color(0xFF059669),
      builder: _buildCellExplorer,
    ),
    _SimulationGame(
      title: 'Life Processes',
      description: 'Explore nutrition, transportation and other life processes.',
      icon: Icons.favorite_rounded,
      color: Color(0xFF16A34A),
      builder: _buildLifeProcesses,
    ),
    _SimulationGame(
      title: 'Respiration Explorer',
      description: 'Discover aerobic and anaerobic respiration.',
      icon: Icons.air_rounded,
      color: Color(0xFF0891B2),
      builder: _buildRespiration,
    ),
    _SimulationGame(
      title: 'Circulation Lab',
      description: 'Explore the heart, blood and circulatory system.',
      icon: Icons.favorite_border_rounded,
      color: Color(0xFFDC2626),
      builder: _buildCirculation,
    ),
    _SimulationGame(
      title: 'Nervous System Explorer',
      description: 'Explore neurons, reflexes and the nervous system.',
      icon: Icons.psychology_rounded,
      color: Color(0xFF7C3AED),
      builder: _buildNervousSystem,
    ),
    _SimulationGame(
      title: 'Plant Coordination Lab',
      description: 'Explore plant hormones, movements and responses.',
      icon: Icons.eco_rounded,
      color: Color(0xFF16A34A),
      builder: _buildPlantCoordination,
    ),
    _SimulationGame(
      title: 'Reproduction Explorer',
      description: 'Learn how organisms reproduce and continue life.',
      icon: Icons.spa_rounded,
      color: Color(0xFFDB2777),
      builder: _buildReproduction,
    ),
    _SimulationGame(
      title: 'Heredity & Evolution Lab',
      description: 'Explore inheritance, variation and evolution.',
      icon: Icons.account_tree_rounded,
      color: Color(0xFF9333EA),
      builder: _buildHeredityEvolution,
    ),
    _SimulationGame(
      title: 'Ecosystem Explorer',
      description: 'Explore food chains, food webs and ecosystems.',
      icon: Icons.forest_rounded,
      color: Color(0xFF15803D),
      builder: _buildEcosystem,
    ),
    _SimulationGame(
      title: 'Environmental Management',
      description: 'Explore conservation, pollution and sustainable living.',
      icon: Icons.public_rounded,
      color: Color(0xFF0F766E),
      builder: _buildEnvironmentalManagement,
    ),
  ];

  final List<_SimulationGame> _chemistryGames = const [
    _SimulationGame(
      title: 'Chemical Reactions',
      description: 'Explore chemical reactions, equations and changes.',
      icon: Icons.change_history_rounded,
      color: Color(0xFFEA580C),
      builder: _buildChemicalReactions,
    ),
    _SimulationGame(
      title: 'Acids, Bases & Salts',
      description: 'Experiment with pH, acids, bases and salts.',
      icon: Icons.science_rounded,
      color: Color(0xFFDC2626),
      builder: _buildAcidsBasesSalts,
    ),
    _SimulationGame(
      title: 'Metals & Non-Metals',
      description: 'Compare the properties and reactions of metals and non-metals.',
      icon: Icons.construction_rounded,
      color: Color(0xFF64748B),
      builder: _buildMetalsNonMetals,
    ),
    _SimulationGame(
      title: 'Carbon Compounds',
      description: 'Explore carbon bonding and important carbon compounds.',
      icon: Icons.account_tree_rounded,
      color: Color(0xFF7C3AED),
      builder: _buildCarbonCompounds,
    ),
    _SimulationGame(
      title: 'Periodic Table Explorer',
      description: 'Explore elements and patterns in the periodic table.',
      icon: Icons.table_chart_rounded,
      color: Color(0xFF2563EB),
      builder: _buildPeriodicTable,
    ),
    _SimulationGame(
      title: 'Separation of Mixtures',
      description: 'Explore filtration, distillation and other separation methods.',
      icon: Icons.filter_alt_rounded,
      color: Color(0xFF0891B2),
      builder: _buildSeparationMixtures,
    ),
  ];

  List<_SimulationGame> get _currentGames {
    switch (_selectedSubject) {
      case 1:
        return _biologyGames;
      case 2:
        return _chemistryGames;
      default:
        return _physicsGames;
    }
  }

  _GameSubject get _currentSubject {
    return _subjects[_selectedSubject];
  }

  void _openSimulation(_SimulationGame game) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SimulationGameWrapper(
          title: game.title,
          simulation: game.builder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subject = _currentSubject;
    final games = _currentGames;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF111827),
        title: const Text(
          'Game Zone',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 22,
          ),
        ),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  16,
                  18,
                  16,
                  8,
                ),
                child: _buildHeader(),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  16,
                  8,
                  16,
                  8,
                ),
                child: _buildSubjectSelector(),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  16,
                  14,
                  16,
                  10,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 5,
                      height: 30,
                      decoration: BoxDecoration(
                        color: subject.color,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${subject.name} Games',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF111827),
                            ),
                          ),
                          Text(
                            '${games.length} interactive simulations',
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFF6B7280),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                16,
                4,
                16,
                30,
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final game = games[index];

                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: 14,
                      ),
                      child: _SimulationCard(
                        game: game,
                        index: index,
                        onTap: () => _openSimulation(game),
                      ),
                    );
                  },
                  childCount: games.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF4F46E5),
            Color(0xFF7C3AED),
          ],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4F46E5).withValues(alpha: 0.20),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.sports_esports_rounded,
              color: Colors.white,
              size: 34,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Learn by Playing!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Explore interactive simulations, take quizzes and earn rewards.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    height: 1.35,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectSelector() {
    return SizedBox(
      height: 128,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _subjects.length,
        separatorBuilder: (_, __) =>
            const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final subject = _subjects[index];
          final selected = index == _selectedSubject;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedSubject = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: 170,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: selected
                    ? subject.color
                    : Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: selected
                      ? subject.color
                      : const Color(0xFFE5E7EB),
                  width: selected ? 2 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: selected
                        ? subject.color.withValues(alpha: 0.20)
                        : Colors.black.withValues(alpha: 0.04),
                    blurRadius: selected ? 16 : 8,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: selected
                              ? Colors.white.withValues(alpha: 0.18)
                              : subject.color.withValues(
                                  alpha: 0.10,
                                ),
                          borderRadius:
                              BorderRadius.circular(13),
                        ),
                        child: Icon(
                          subject.icon,
                          color: selected
                              ? Colors.white
                              : subject.color,
                          size: 23,
                        ),
                      ),
                      const Spacer(),
                      if (selected)
                        const Icon(
                          Icons.check_circle_rounded,
                          color: Colors.white,
                          size: 21,
                        ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    subject.name,
                    style: TextStyle(
                      color: selected
                          ? Colors.white
                          : const Color(0xFF111827),
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    index == 0
                        ? '12 simulations'
                        : index == 1
                            ? '10 simulations'
                            : '6 simulations',
                    style: TextStyle(
                      color: selected
                          ? Colors.white.withValues(alpha: 0.85)
                          : const Color(0xFF6B7280),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _GameSubject {
  final String name;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _GameSubject({
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}

class _SimulationGame {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final Widget Function() builder;

  const _SimulationGame({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.builder,
  });
}

class _SimulationCard extends StatelessWidget {
  final _SimulationGame game;
  final int index;
  final VoidCallback onTap;

  const _SimulationCard({
    required this.game,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: const Color(0xFFE5E7EB),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.035),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  color: game.color.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  game.icon,
                  color: game.color,
                  size: 30,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SIMULATION ${index + 1}',
                      style: TextStyle(
                        color: game.color,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      game.title,
                      style: const TextStyle(
                        color: Color(0xFF111827),
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      game.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 12,
                        height: 1.35,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: game.color,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: 25,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// PHYSICS BUILDERS
// ---------------------------------------------------------------------------

Widget _buildCircuit() {
  return const CircuitSimulationScreen();
}

Widget _buildMagneticField() {
  return const MagneticFieldSimulationScreen();
}

Widget _buildLightReflection() {
  return const LightReflectionSimulationScreen();
}

Widget _buildMotionForces() {
  return const MotionForcesSimulationScreen();
}

Widget _buildSoundWaves() {
  return const SoundWavesSimulationScreen();
}

Widget _buildRefractionLenses() {
  return const RefractionLensesSimulationScreen();
}

Widget _buildHumanEye() {
  return const HumanEyeSimulationScreen();
}

Widget _buildElectromagneticInduction() {
  return const ElectromagneticInductionSimulationScreen();
}

Widget _buildHeatEnergy() {
  return const HeatEnergySimulationScreen();
}

Widget _buildGravitation() {
  return const GravitationSimulationScreen();
}

Widget _buildWorkEnergyPower() {
  return const WorkEnergyPowerSimulationScreen();
}

Widget _buildPressureBuoyancy() {
  return const PressureBuoyancySimulationScreen();
}

// ---------------------------------------------------------------------------
// BIOLOGY BUILDERS
// ---------------------------------------------------------------------------

Widget _buildCellExplorer() {
  return const CellExplorerSimulationScreen();
}

Widget _buildLifeProcesses() {
  return const LifeProcessesSimulationScreen();
}

Widget _buildRespiration() {
  return const RespirationSimulationScreen();
}

Widget _buildCirculation() {
  return const CirculationSimulationScreen();
}

Widget _buildNervousSystem() {
  return const NervousSystemSimulationScreen();
}

Widget _buildPlantCoordination() {
  return const PlantCoordinationSimulationScreen();
}

Widget _buildReproduction() {
  return const ReproductionSimulationScreen();
}

Widget _buildHeredityEvolution() {
  return const HeredityEvolutionSimulationScreen();
}

Widget _buildEcosystem() {
  return const EcosystemSimulationScreen();
}

Widget _buildEnvironmentalManagement() {
  return const EnvironmentalManagementSimulationScreen();
}

// ---------------------------------------------------------------------------
// CHEMISTRY BUILDERS
// ---------------------------------------------------------------------------

Widget _buildChemicalReactions() {
  return const ChemicalReactionsSimulationScreen();
}

Widget _buildAcidsBasesSalts() {
  return const AcidsBasesSaltsSimulationScreen();
}

Widget _buildMetalsNonMetals() {
  return const MetalsNonmetalsSimulationScreen();
}

Widget _buildCarbonCompounds() {
  return const CarbonCompoundsSimulationScreen();
}

Widget _buildPeriodicTable() {
  return const PeriodicTableExplorerSimulationScreen();
}

Widget _buildSeparationMixtures() {
  return const SeparationMixturesSimulationScreen();
}