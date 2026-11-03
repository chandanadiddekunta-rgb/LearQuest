import 'package:flutter/material.dart';

class SimulationQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const SimulationQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class SimulationQuizConfig {
  final String id;
  final String subject;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<SimulationQuestion> questions;

  const SimulationQuizConfig({
    required this.id,
    required this.subject,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.questions,
  });
}

class SimulationQuizCatalog {
  static SimulationQuizConfig electricity =
      const SimulationQuizConfig(
    id: 'electricity_circuit',
    subject: 'Physics',
    title: 'Electricity & Circuit Builder',
    subtitle: 'Test your understanding of electric circuits',
    icon: Icons.bolt_rounded,
    color: Color(0xFFFFB020),
    questions: [
      SimulationQuestion(
        question:
            'Which component provides electrical energy in a simple circuit?',
        options: [
          'Battery',
          'Switch',
          'Resistor',
          'Bulb',
        ],
        correctIndex: 0,
        explanation:
            'A battery provides electrical energy to the circuit.',
      ),
      SimulationQuestion(
        question:
            'What happens when a switch in a simple circuit is open?',
        options: [
          'Current stops flowing',
          'Current doubles',
          'Voltage becomes zero everywhere',
          'The bulb becomes brighter',
        ],
        correctIndex: 0,
        explanation:
            'An open switch breaks the conducting path, so current cannot flow.',
      ),
      SimulationQuestion(
        question:
            'Which quantity is measured in amperes?',
        options: [
          'Current',
          'Voltage',
          'Resistance',
          'Power',
        ],
        correctIndex: 0,
        explanation:
            'Electric current is measured in amperes (A).',
      ),
      SimulationQuestion(
        question:
            'Which instrument is connected in series to measure current?',
        options: [
          'Ammeter',
          'Voltmeter',
          'Thermometer',
          'Barometer',
        ],
        correctIndex: 0,
        explanation:
            'An ammeter is connected in series to measure current.',
      ),
      SimulationQuestion(
        question:
            'What is the SI unit of electrical resistance?',
        options: [
          'Ohm',
          'Volt',
          'Ampere',
          'Watt',
        ],
        correctIndex: 0,
        explanation:
            'Electrical resistance is measured in ohms (Ω).',
      ),
    ],
  );

  static SimulationQuizConfig magneticField =
      const SimulationQuizConfig(
    id: 'magnetic_field',
    subject: 'Physics',
    title: 'Magnetic Field Explorer',
    subtitle: 'Challenge yourself on magnetism',
    icon: Icons.explore_rounded,
    color: Color(0xFF6366F1),
    questions: [
      SimulationQuestion(
        question:
            'Where is the magnetic field of a bar magnet strongest?',
        options: [
          'Near the poles',
          'At the centre only',
          'Far away from the magnet',
          'It is equally strong everywhere',
        ],
        correctIndex: 0,
        explanation:
            'The magnetic field is strongest near the poles of a bar magnet.',
      ),
      SimulationQuestion(
        question:
            'Which poles of magnets repel each other?',
        options: [
          'Like poles',
          'Unlike poles',
          'Only north poles',
          'Only south poles',
        ],
        correctIndex: 0,
        explanation:
            'Like magnetic poles repel, while unlike poles attract.',
      ),
      SimulationQuestion(
        question:
            'What happens to a compass near a magnet?',
        options: [
          'Its needle responds to the magnetic field',
          'It stops being magnetic permanently',
          'It becomes an electric bulb',
          'Nothing happens',
        ],
        correctIndex: 0,
        explanation:
            'A compass needle aligns with the surrounding magnetic field.',
      ),
      SimulationQuestion(
        question:
            'Magnetic field lines outside a bar magnet go from:',
        options: [
          'North to South',
          'South to North only',
          'East to West',
          'Centre to centre',
        ],
        correctIndex: 0,
        explanation:
            'Outside a bar magnet, conventional magnetic field lines run from north to south.',
      ),
      SimulationQuestion(
        question:
            'Which material is strongly attracted by a magnet?',
        options: [
          'Iron',
          'Wood',
          'Glass',
          'Plastic',
        ],
        correctIndex: 0,
        explanation:
            'Iron is a ferromagnetic material and is strongly attracted to magnets.',
      ),
    ],
  );

  static SimulationQuizConfig lightReflection =
      const SimulationQuizConfig(
    id: 'light_reflection',
    subject: 'Physics',
    title: 'Light & Reflection Lab',
    subtitle: 'Test reflection and mirrors',
    icon: Icons.wb_sunny_rounded,
    color: Color(0xFFF59E0B),
    questions: [
      SimulationQuestion(
        question:
            'The angle of incidence is measured between the incident ray and:',
        options: [
          'The normal',
          'The mirror surface',
          'The reflected ray',
          'The object',
        ],
        correctIndex: 0,
        explanation:
            'The angle of incidence is measured between the incident ray and the normal.',
      ),
      SimulationQuestion(
        question:
            'According to the law of reflection, the angle of incidence is:',
        options: [
          'Equal to the angle of reflection',
          'Always twice the reflection angle',
          'Always zero',
          'Always greater',
        ],
        correctIndex: 0,
        explanation:
            'The angle of incidence equals the angle of reflection.',
      ),
      SimulationQuestion(
        question:
            'A plane mirror normally forms an image that is:',
        options: [
          'Virtual and erect',
          'Real and inverted',
          'Always magnified',
          'Always diminished',
        ],
        correctIndex: 0,
        explanation:
            'A plane mirror forms a virtual, erect image of the same size as the object.',
      ),
      SimulationQuestion(
        question:
            'Which surface gives regular reflection more easily?',
        options: [
          'Smooth surface',
          'Very rough surface',
          'Soft cloth',
          'Unpolished paper',
        ],
        correctIndex: 0,
        explanation:
            'A smooth surface produces regular reflection because reflected rays remain orderly.',
      ),
      SimulationQuestion(
        question:
            'The line perpendicular to a reflecting surface at the point of incidence is called:',
        options: [
          'Normal',
          'Tangent',
          'Principal axis',
          'Focus',
        ],
        correctIndex: 0,
        explanation:
            'The perpendicular line at the point of incidence is called the normal.',
      ),
    ],
  );

  static SimulationQuizConfig motionForces =
      const SimulationQuizConfig(
    id: 'motion_forces',
    subject: 'Physics',
    title: 'Motion & Forces Lab',
    subtitle: 'Challenge your understanding of forces',
    icon: Icons.speed_rounded,
    color: Color(0xFFEF4444),
    questions: [
      SimulationQuestion(
        question:
            'What is the SI unit of force?',
        options: [
          'Newton',
          'Joule',
          'Watt',
          'Pascal',
        ],
        correctIndex: 0,
        explanation:
            'Force is measured in newtons (N).',
      ),
      SimulationQuestion(
        question:
            'According to Newton’s second law, force is related to:',
        options: [
          'Mass and acceleration',
          'Mass and temperature',
          'Volume and density only',
          'Time and distance only',
        ],
        correctIndex: 0,
        explanation:
            'Newton’s second law is expressed as F = ma.',
      ),
      SimulationQuestion(
        question:
            'If the net force on an object is zero, the object:',
        options: [
          'Has no acceleration',
          'Must always be stationary',
          'Must speed up',
          'Must move in a circle',
        ],
        correctIndex: 0,
        explanation:
            'Zero net force means zero acceleration. The object can be at rest or move at constant velocity.',
      ),
      SimulationQuestion(
        question:
            'Which force opposes relative motion between surfaces?',
        options: [
          'Friction',
          'Gravity',
          'Magnetic force',
          'Buoyant force',
        ],
        correctIndex: 0,
        explanation:
            'Friction opposes relative motion between contacting surfaces.',
      ),
      SimulationQuestion(
        question:
            'Acceleration describes the rate of change of:',
        options: [
          'Velocity',
          'Mass',
          'Temperature',
          'Density',
        ],
        correctIndex: 0,
        explanation:
            'Acceleration is the rate of change of velocity.',
      ),
    ],
  );

  static SimulationQuizConfig soundWaves =
      const SimulationQuizConfig(
    id: 'sound_waves',
    subject: 'Physics',
    title: 'Sound & Waves Lab',
    subtitle: 'Explore frequency, wavelength and sound',
    icon: Icons.graphic_eq_rounded,
    color: Color(0xFF8B5CF6),
    questions: [
      SimulationQuestion(
        question:
            'Sound needs what to travel from one place to another?',
        options: [
          'A medium',
          'A vacuum',
          'Only sunlight',
          'Only electricity',
        ],
        correctIndex: 0,
        explanation:
            'Sound is a mechanical wave and requires a material medium.',
      ),
      SimulationQuestion(
        question:
            'Frequency is measured in:',
        options: [
          'Hertz',
          'Newton',
          'Joule',
          'Pascal',
        ],
        correctIndex: 0,
        explanation:
            'Frequency is measured in hertz (Hz).',
      ),
      SimulationQuestion(
        question:
            'A higher frequency generally produces a higher:',
        options: [
          'Pitch',
          'Mass',
          'Density',
          'Temperature',
        ],
        correctIndex: 0,
        explanation:
            'Pitch is associated with the frequency of a sound wave.',
      ),
      SimulationQuestion(
        question:
            'The distance between two successive corresponding points of a wave is called:',
        options: [
          'Wavelength',
          'Amplitude',
          'Frequency',
          'Period only',
        ],
        correctIndex: 0,
        explanation:
            'The distance between successive crests or compressions is wavelength.',
      ),
      SimulationQuestion(
        question:
            'Which property is mainly related to the loudness of sound?',
        options: [
          'Amplitude',
          'Frequency',
          'Wavelength only',
          'Speed only',
        ],
        correctIndex: 0,
        explanation:
            'Greater amplitude generally corresponds to greater loudness.',
      ),
    ],
  );

  static SimulationQuizConfig refractionLenses =
      const SimulationQuizConfig(
    id: 'refraction_lenses',
    subject: 'Physics',
    title: 'Refraction & Lenses Lab',
    subtitle: 'Test your understanding of refraction',
    icon: Icons.center_focus_strong_rounded,
    color: Color(0xFF06B6D4),
    questions: [
      SimulationQuestion(
        question:
            'Refraction occurs when light:',
        options: [
          'Changes direction when entering another medium',
          'Stops permanently',
          'Always travels in a straight line',
          'Becomes sound',
        ],
        correctIndex: 0,
        explanation:
            'Refraction is the change in direction of light when it passes between media with different optical properties.',
      ),
      SimulationQuestion(
        question:
            'A convex lens is generally:',
        options: [
          'Converging',
          'Diverging',
          'Opaque',
          'Non-optical',
        ],
        correctIndex: 0,
        explanation:
            'A convex lens converges parallel rays toward a focus.',
      ),
      SimulationQuestion(
        question:
            'The point where parallel rays converge after passing through a convex lens is called:',
        options: [
          'Principal focus',
          'Optical centre',
          'Pole',
          'Normal',
        ],
        correctIndex: 0,
        explanation:
            'Parallel rays converge at the principal focus of a convex lens.',
      ),
      SimulationQuestion(
        question:
            'When light enters a denser optical medium from a rarer medium, it generally bends:',
        options: [
          'Towards the normal',
          'Away from the normal',
          'Along the surface always',
          'Into darkness',
        ],
        correctIndex: 0,
        explanation:
            'Light generally bends towards the normal when entering an optically denser medium.',
      ),
      SimulationQuestion(
        question:
            'Which lens is commonly used to correct myopia?',
        options: [
          'Concave lens',
          'Convex lens',
          'Cylindrical mirror',
          'Plane glass only',
        ],
        correctIndex: 0,
        explanation:
            'A concave lens is used to correct myopia.',
      ),
    ],
  );

  static SimulationQuizConfig humanEye =
      const SimulationQuizConfig(
    id: 'human_eye',
    subject: 'Biology',
    title: 'Human Eye Explorer',
    subtitle: 'Test your understanding of vision',
    icon: Icons.visibility_rounded,
    color: Color(0xFF14B8A6),
    questions: [
      SimulationQuestion(
        question:
            'Which part of the eye controls the amount of light entering it?',
        options: [
          'Iris',
          'Retina',
          'Optic nerve',
          'Cornea only',
        ],
        correctIndex: 0,
        explanation:
            'The iris controls the size of the pupil and therefore the amount of light entering the eye.',
      ),
      SimulationQuestion(
        question:
            'The image of an object is formed on the:',
        options: [
          'Retina',
          'Iris',
          'Pupil',
          'Optic nerve only',
        ],
        correctIndex: 0,
        explanation:
            'The retina receives the focused image.',
      ),
      SimulationQuestion(
        question:
            'Which part carries visual signals from the eye to the brain?',
        options: [
          'Optic nerve',
          'Iris',
          'Lens',
          'Pupil',
        ],
        correctIndex: 0,
        explanation:
            'The optic nerve carries signals from the retina to the brain.',
      ),
      SimulationQuestion(
        question:
            'The lens of the human eye helps to:',
        options: [
          'Focus light',
          'Produce blood',
          'Control heartbeat',
          'Detect sound',
        ],
        correctIndex: 0,
        explanation:
            'The eye lens changes shape to focus light on the retina.',
      ),
      SimulationQuestion(
        question:
            'The ability of the eye lens to adjust its focal length is called:',
        options: [
          'Accommodation',
          'Reflection',
          'Diffusion',
          'Respiration',
        ],
        correctIndex: 0,
        explanation:
            'Accommodation allows the eye to focus on objects at different distances.',
      ),
    ],
  );

  static SimulationQuizConfig chemicalReactions =
      const SimulationQuizConfig(
    id: 'chemical_reactions',
    subject: 'Chemistry',
    title: 'Chemical Reactions Lab',
    subtitle: 'Identify and understand chemical changes',
    icon: Icons.science_rounded,
    color: Color(0xFF10B981),
    questions: [
      SimulationQuestion(
        question:
            'A chemical reaction produces:',
        options: [
          'New substances',
          'Only a change in position',
          'Only a change in shape',
          'No change in matter',
        ],
        correctIndex: 0,
        explanation:
            'Chemical reactions involve the formation of new substances.',
      ),
      SimulationQuestion(
        question:
            'Which observation can indicate that a chemical reaction has occurred?',
        options: [
          'Gas formation',
          'Only cutting paper',
          'Only moving an object',
          'Only changing location',
        ],
        correctIndex: 0,
        explanation:
            'Gas formation can be evidence of a chemical reaction.',
      ),
      SimulationQuestion(
        question:
            'A reaction that releases heat is called:',
        options: [
          'Exothermic',
          'Endothermic',
          'Neutral',
          'Mechanical',
        ],
        correctIndex: 0,
        explanation:
            'An exothermic reaction releases heat to the surroundings.',
      ),
      SimulationQuestion(
        question:
            'A reaction that absorbs heat is called:',
        options: [
          'Endothermic',
          'Exothermic',
          'Magnetic',
          'Optical',
        ],
        correctIndex: 0,
        explanation:
            'An endothermic reaction absorbs heat from the surroundings.',
      ),
      SimulationQuestion(
        question:
            'In a balanced chemical equation, the number of atoms of each element is:',
        options: [
          'Equal on both sides',
          'Always greater on the product side',
          'Always greater on the reactant side',
          'Ignored',
        ],
        correctIndex: 0,
        explanation:
            'A balanced equation conserves atoms of each element on both sides.',
      ),
    ],
  );

  static SimulationQuizConfig acidsBasesSalts =
      const SimulationQuizConfig(
    id: 'acids_bases_salts',
    subject: 'Chemistry',
    title: 'Acids, Bases & Salts Lab',
    subtitle: 'Explore pH and neutralisation',
    icon: Icons.opacity_rounded,
    color: Color(0xFFEF4444),
    questions: [
      SimulationQuestion(
        question:
            'A solution with pH less than 7 is generally:',
        options: [
          'Acidic',
          'Basic',
          'Neutral',
          'Always salty',
        ],
        correctIndex: 0,
        explanation:
            'At standard conditions, pH values below 7 indicate acidic solutions.',
      ),
      SimulationQuestion(
        question:
            'A solution with pH equal to 7 is generally:',
        options: [
          'Neutral',
          'Strongly acidic',
          'Strongly basic',
          'Always corrosive',
        ],
        correctIndex: 0,
        explanation:
            'A pH of 7 represents a neutral solution at standard conditions.',
      ),
      SimulationQuestion(
        question:
            'A base turns red litmus:',
        options: [
          'Blue',
          'Green',
          'Yellow',
          'Black',
        ],
        correctIndex: 0,
        explanation:
            'Bases turn red litmus paper blue.',
      ),
      SimulationQuestion(
        question:
            'The reaction between an acid and a base is called:',
        options: [
          'Neutralisation',
          'Combustion',
          'Sublimation',
          'Distillation',
        ],
        correctIndex: 0,
        explanation:
            'An acid and a base react in a neutralisation reaction.',
      ),
      SimulationQuestion(
        question:
            'Which substance is commonly used to indicate pH?',
        options: [
          'Universal indicator',
          'Copper wire',
          'Sand',
          'Graphite only',
        ],
        correctIndex: 0,
        explanation:
            'Universal indicator gives different colours across a range of pH values.',
      ),
    ],
  );

  static SimulationQuizConfig metalsNonmetals =
      const SimulationQuizConfig(
    id: 'metals_nonmetals',
    subject: 'Chemistry',
    title: 'Metals & Non-metals Lab',
    subtitle: 'Explore properties and reactions',
    icon: Icons.construction_rounded,
    color: Color(0xFF64748B),
    questions: [
      SimulationQuestion(
        question:
            'Which property is typical of many metals?',
        options: [
          'Good electrical conductivity',
          'Always brittle',
          'Always poor conductivity',
          'Always gaseous',
        ],
        correctIndex: 0,
        explanation:
            'Many metals conduct electricity well because of their mobile electrons.',
      ),
      SimulationQuestion(
        question:
            'The ability of a metal to be drawn into wires is called:',
        options: [
          'Ductility',
          'Malleability',
          'Sonority',
          'Density',
        ],
        correctIndex: 0,
        explanation:
            'Ductility is the ability to be drawn into wires.',
      ),
      SimulationQuestion(
        question:
            'The ability of a metal to be beaten into sheets is called:',
        options: [
          'Malleability',
          'Ductility',
          'Elasticity',
          'Solubility',
        ],
        correctIndex: 0,
        explanation:
            'Malleability is the ability to be hammered into sheets.',
      ),
      SimulationQuestion(
        question:
            'Which metal is liquid at room temperature?',
        options: [
          'Mercury',
          'Iron',
          'Copper',
          'Aluminium',
        ],
        correctIndex: 0,
        explanation:
            'Mercury is a metal that is liquid at room temperature.',
      ),
      SimulationQuestion(
        question:
            'Non-metals generally tend to be:',
        options: [
          'Poor conductors of electricity',
          'Always shiny',
          'Always ductile',
          'Always malleable',
        ],
        correctIndex: 0,
        explanation:
            'Most non-metals are poor conductors of electricity, with notable exceptions such as graphite.',
      ),
    ],
  );

  static SimulationQuizConfig carbonCompounds =
      const SimulationQuizConfig(
    id: 'carbon_compounds',
    subject: 'Chemistry',
    title: 'Carbon Compounds Lab',
    subtitle: 'Explore carbon chemistry',
    icon: Icons.hub_rounded,
    color: Color(0xFF8B5CF6),
    questions: [
      SimulationQuestion(
        question:
            'Carbon has the ability to form long chains mainly because of:',
        options: [
          'Catenation',
          'Neutralisation',
          'Electrolysis',
          'Distillation',
        ],
        correctIndex: 0,
        explanation:
            'Catenation is the ability of carbon atoms to bond with one another to form chains and rings.',
      ),
      SimulationQuestion(
        question:
            'The valency of carbon is:',
        options: [
          '4',
          '1',
          '2',
          '8',
        ],
        correctIndex: 0,
        explanation:
            'Carbon is tetravalent and commonly forms four covalent bonds.',
      ),
      SimulationQuestion(
        question:
            'Compounds containing only carbon and hydrogen are called:',
        options: [
          'Hydrocarbons',
          'Alcohols',
          'Salts',
          'Oxides',
        ],
        correctIndex: 0,
        explanation:
            'Hydrocarbons contain only carbon and hydrogen.',
      ),
      SimulationQuestion(
        question:
            'Which functional group is present in alcohols?',
        options: [
          'Hydroxyl group',
          'Carboxyl group only',
          'Amino group only',
          'Halide only',
        ],
        correctIndex: 0,
        explanation:
            'Alcohols contain the hydroxyl functional group, –OH.',
      ),
      SimulationQuestion(
        question:
            'A saturated hydrocarbon contains:',
        options: [
          'Only single carbon-carbon bonds',
          'Only triple bonds',
          'Only double bonds',
          'No carbon atoms',
        ],
        correctIndex: 0,
        explanation:
            'Saturated hydrocarbons contain only single carbon-carbon bonds.',
      ),
    ],
  );

  static SimulationQuizConfig periodicTable =
      const SimulationQuizConfig(
    id: 'periodic_table',
    subject: 'Chemistry',
    title: 'Periodic Table Explorer',
    subtitle: 'Master elements and periodic trends',
    icon: Icons.grid_4x4_rounded,
    color: Color(0xFF0EA5E9),
    questions: [
      SimulationQuestion(
        question:
            'The modern periodic table is arranged according to increasing:',
        options: [
          'Atomic number',
          'Mass only',
          'Density only',
          'Melting point',
        ],
        correctIndex: 0,
        explanation:
            'The modern periodic table is arranged by increasing atomic number.',
      ),
      SimulationQuestion(
        question:
            'Elements in the same group generally have similar:',
        options: [
          'Chemical properties',
          'Atomic masses only',
          'Colours only',
          'Densities only',
        ],
        correctIndex: 0,
        explanation:
            'Elements in the same group have related electronic configurations and similar chemical properties.',
      ),
      SimulationQuestion(
        question:
            'The horizontal rows of the periodic table are called:',
        options: [
          'Periods',
          'Groups',
          'Blocks only',
          'Families only',
        ],
        correctIndex: 0,
        explanation:
            'Horizontal rows are called periods.',
      ),
      SimulationQuestion(
        question:
            'The vertical columns of the periodic table are called:',
        options: [
          'Groups',
          'Periods',
          'Rows',
          'Series only',
        ],
        correctIndex: 0,
        explanation:
            'Vertical columns are called groups.',
      ),
      SimulationQuestion(
        question:
            'Which of these is a noble gas?',
        options: [
          'Neon',
          'Sodium',
          'Chlorine',
          'Calcium',
        ],
        correctIndex: 0,
        explanation:
            'Neon belongs to Group 18, the noble gases.',
      ),
    ],
  );

  static SimulationQuizConfig separationMixtures =
      const SimulationQuizConfig(
    id: 'separation_mixtures',
    subject: 'Chemistry',
    title: 'Separation of Mixtures Lab',
    subtitle: 'Choose the correct separation technique',
    icon: Icons.filter_alt_rounded,
    color: Color(0xFF14B8A6),
    questions: [
      SimulationQuestion(
        question:
            'Which method can separate an insoluble solid from a liquid?',
        options: [
          'Filtration',
          'Distillation',
          'Chromatography only',
          'Sublimation only',
        ],
        correctIndex: 0,
        explanation:
            'Filtration separates an insoluble solid from a liquid.',
      ),
      SimulationQuestion(
        question:
            'Which method is useful for separating coloured components of ink?',
        options: [
          'Chromatography',
          'Filtration',
          'Magnetic separation',
          'Decantation only',
        ],
        correctIndex: 0,
        explanation:
            'Paper chromatography can separate different coloured components of ink.',
      ),
      SimulationQuestion(
        question:
            'Distillation can separate liquids mainly because they have different:',
        options: [
          'Boiling points',
          'Colours',
          'Shapes',
          'Masses only',
        ],
        correctIndex: 0,
        explanation:
            'Distillation uses differences in boiling points.',
      ),
      SimulationQuestion(
        question:
            'A magnet can be used to separate a mixture containing:',
        options: [
          'Iron particles',
          'Sugar',
          'Salt',
          'Water',
        ],
        correctIndex: 0,
        explanation:
            'Iron is magnetic and can be separated using a magnet.',
      ),
      SimulationQuestion(
        question:
            'Evaporation can be used to obtain a dissolved:',
        options: [
          'Solid solute',
          'Magnet',
          'Gas cylinder',
          'Filter paper',
        ],
        correctIndex: 0,
        explanation:
            'Evaporation removes the solvent and leaves the dissolved solid behind.',
      ),
    ],
  );

  static SimulationQuizConfig lifeProcesses =
      const SimulationQuizConfig(
    id: 'life_processes',
    subject: 'Biology',
    title: 'Life Processes Lab',
    subtitle: 'Test nutrition, respiration and transport',
    icon: Icons.favorite_rounded,
    color: Color(0xFFEF4444),
    questions: [
      SimulationQuestion(
        question:
            'Which process releases usable energy from food?',
        options: [
          'Respiration',
          'Photosynthesis only',
          'Excretion',
          'Transpiration',
        ],
        correctIndex: 0,
        explanation:
            'Respiration releases usable energy from food molecules.',
      ),
      SimulationQuestion(
        question:
            'Plants prepare food mainly by:',
        options: [
          'Photosynthesis',
          'Respiration',
          'Excretion',
          'Digestion',
        ],
        correctIndex: 0,
        explanation:
            'Photosynthesis allows green plants to synthesize food using light energy.',
      ),
      SimulationQuestion(
        question:
            'Which system transports blood in humans?',
        options: [
          'Circulatory system',
          'Digestive system',
          'Skeletal system',
          'Reproductive system',
        ],
        correctIndex: 0,
        explanation:
            'The circulatory system transports blood throughout the body.',
      ),
      SimulationQuestion(
        question:
            'Removal of metabolic waste is called:',
        options: [
          'Excretion',
          'Nutrition',
          'Growth',
          'Reproduction',
        ],
        correctIndex: 0,
        explanation:
            'Excretion removes metabolic wastes from the body.',
      ),
      SimulationQuestion(
        question:
            'Which gas is used during aerobic respiration?',
        options: [
          'Oxygen',
          'Nitrogen',
          'Helium',
          'Hydrogen',
        ],
        correctIndex: 0,
        explanation:
            'Aerobic respiration uses oxygen to release energy efficiently from food.',
      ),
    ],
  );

  static SimulationQuizConfig respiration =
      const SimulationQuizConfig(
    id: 'respiration',
    subject: 'Biology',
    title: 'Respiration Lab',
    subtitle: 'Explore how cells release energy',
    icon: Icons.air_rounded,
    color: Color(0xFF38BDF8),
    questions: [
      SimulationQuestion(
        question:
            'The main purpose of cellular respiration is to:',
        options: [
          'Release usable energy from food',
          'Produce sunlight',
          'Make bones',
          'Transport oxygen only',
        ],
        correctIndex: 0,
        explanation:
            'Cellular respiration releases energy that cells can use.',
      ),
      SimulationQuestion(
        question:
            'Aerobic respiration requires:',
        options: [
          'Oxygen',
          'Only nitrogen',
          'Only carbon dioxide',
          'No reactants',
        ],
        correctIndex: 0,
        explanation:
            'Aerobic respiration uses oxygen.',
      ),
      SimulationQuestion(
        question:
            'Which organ is mainly responsible for gas exchange in humans?',
        options: [
          'Lungs',
          'Stomach',
          'Kidney',
          'Brain',
        ],
        correctIndex: 0,
        explanation:
            'Gas exchange occurs mainly in the lungs.',
      ),
      SimulationQuestion(
        question:
            'The tiny air sacs in lungs are called:',
        options: [
          'Alveoli',
          'Nephrons',
          'Villi',
          'Axons',
        ],
        correctIndex: 0,
        explanation:
            'Alveoli provide a large surface for gas exchange.',
      ),
      SimulationQuestion(
        question:
            'During respiration, cells use energy mainly in the form of:',
        options: [
          'ATP',
          'DNA',
          'Water only',
          'Oxygen only',
        ],
        correctIndex: 0,
        explanation:
            'ATP is the main immediate energy currency used by cells.',
      ),
    ],
  );

  static SimulationQuizConfig circulation =
      const SimulationQuizConfig(
    id: 'circulation',
    subject: 'Biology',
    title: 'Circulation Lab',
    subtitle: 'Explore blood and the heart',
    icon: Icons.favorite_border_rounded,
    color: Color(0xFFDC2626),
    questions: [
      SimulationQuestion(
        question:
            'Which organ pumps blood throughout the body?',
        options: [
          'Heart',
          'Lung',
          'Kidney',
          'Liver',
        ],
        correctIndex: 0,
        explanation:
            'The heart pumps blood through the circulatory system.',
      ),
      SimulationQuestion(
        question:
            'Red blood cells mainly transport:',
        options: [
          'Oxygen',
          'Bile',
          'Urine',
          'Digestive enzymes',
        ],
        correctIndex: 0,
        explanation:
            'Red blood cells contain haemoglobin, which helps transport oxygen.',
      ),
      SimulationQuestion(
        question:
            'Which blood component helps in clotting?',
        options: [
          'Platelets',
          'Red blood cells',
          'Plasma only',
          'Neurons',
        ],
        correctIndex: 0,
        explanation:
            'Platelets play an important role in blood clotting.',
      ),
      SimulationQuestion(
        question:
            'Blood vessels that carry blood away from the heart are:',
        options: [
          'Arteries',
          'Veins',
          'Capillaries only',
          'Nephrons',
        ],
        correctIndex: 0,
        explanation:
            'Arteries carry blood away from the heart.',
      ),
      SimulationQuestion(
        question:
            'Blood vessels that connect arteries and veins at tissues are:',
        options: [
          'Capillaries',
          'Bronchi',
          'Alveoli',
          'Neurons',
        ],
        correctIndex: 0,
        explanation:
            'Capillaries form tiny networks where exchange with tissues occurs.',
      ),
    ],
  );

  static SimulationQuizConfig nervousSystem =
      const SimulationQuizConfig(
    id: 'nervous_system',
    subject: 'Biology',
    title: 'Nervous System Lab',
    subtitle: 'Explore how the body responds',
    icon: Icons.psychology_rounded,
    color: Color(0xFF7C3AED),
    questions: [
      SimulationQuestion(
        question:
            'The basic structural and functional unit of the nervous system is:',
        options: [
          'Neuron',
          'Nephron',
          'Alveolus',
          'Platelet',
        ],
        correctIndex: 0,
        explanation:
            'A neuron is the basic functional unit of the nervous system.',
      ),
      SimulationQuestion(
        question:
            'Which organ is the main control centre of the nervous system?',
        options: [
          'Brain',
          'Heart',
          'Stomach',
          'Lung',
        ],
        correctIndex: 0,
        explanation:
            'The brain coordinates many nervous system functions.',
      ),
      SimulationQuestion(
        question:
            'A rapid automatic response to a stimulus is called:',
        options: [
          'Reflex action',
          'Digestion',
          'Respiration',
          'Circulation',
        ],
        correctIndex: 0,
        explanation:
            'A reflex action is a rapid, automatic response to a stimulus.',
      ),
      SimulationQuestion(
        question:
            'Which part of a neuron usually receives signals?',
        options: [
          'Dendrites',
          'Axon terminal only',
          'Cell wall',
          'Platelet',
        ],
        correctIndex: 0,
        explanation:
            'Dendrites receive signals from other neurons or receptors.',
      ),
      SimulationQuestion(
        question:
            'The spinal cord is part of the:',
        options: [
          'Central nervous system',
          'Digestive system',
          'Circulatory system',
          'Respiratory system',
        ],
        correctIndex: 0,
        explanation:
            'The brain and spinal cord together form the central nervous system.',
      ),
    ],
  );

  static SimulationQuizConfig ecosystem =
      const SimulationQuizConfig(
    id: 'ecosystem',
    subject: 'Biology',
    title: 'Ecosystem Lab',
    subtitle: 'Test food chains and ecosystems',
    icon: Icons.eco_rounded,
    color: Color(0xFF16A34A),
    questions: [
      SimulationQuestion(
        question:
            'Organisms that make their own food are called:',
        options: [
          'Producers',
          'Consumers',
          'Decomposers only',
          'Parasites only',
        ],
        correctIndex: 0,
        explanation:
            'Producers such as green plants make their own food.',
      ),
      SimulationQuestion(
        question:
            'Which organisms break down dead organic matter?',
        options: [
          'Decomposers',
          'Producers',
          'Herbivores only',
          'Predators only',
        ],
        correctIndex: 0,
        explanation:
            'Decomposers break down dead organic matter and recycle nutrients.',
      ),
      SimulationQuestion(
        question:
            'A sequence showing who eats whom is called:',
        options: [
          'Food chain',
          'Water cycle',
          'Rock cycle',
          'Respiratory pathway',
        ],
        correctIndex: 0,
        explanation:
            'A food chain shows the transfer of food and energy between organisms.',
      ),
      SimulationQuestion(
        question:
            'Which is an example of a producer?',
        options: [
          'Green plant',
          'Tiger',
          'Mushroom',
          'Human',
        ],
        correctIndex: 0,
        explanation:
            'Green plants are producers because they make food through photosynthesis.',
      ),
      SimulationQuestion(
        question:
            'Energy in most ecosystems ultimately comes from:',
        options: [
          'The Sun',
          'The Moon',
          'Soil only',
          'Rocks only',
        ],
        correctIndex: 0,
        explanation:
            'Solar energy is the primary energy source for most ecosystems.',
      ),
    ],
  );

  static List<SimulationQuizConfig> all = [
    electricity,
    magneticField,
    lightReflection,
    motionForces,
    soundWaves,
    refractionLenses,
    humanEye,
    chemicalReactions,
    acidsBasesSalts,
    metalsNonmetals,
    carbonCompounds,
    periodicTable,
    separationMixtures,
    lifeProcesses,
    respiration,
    circulation,
    nervousSystem,
    ecosystem,
  ];

  static SimulationQuizConfig find(
    String id,
  ) {
    return all.firstWhere(
      (item) => item.id == id,
      orElse: () => electricity,
    );
  }
}