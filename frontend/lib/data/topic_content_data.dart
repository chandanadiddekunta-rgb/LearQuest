// lib/data/topic_content_data.dartS
// LEARNQUEST
// CLASS 10 - TAMIL NADU STATE BOARD
// SCIENCE - COMPLETE TOPIC CONTENT
//
// Paste this entire file over:
// lib/data/topic_content_data.dart
//
// No changes are required in topic_learning_screen.dart.
import 'math_topic_content_data.dart';
import 'tamil_topic_content_data.dart';
import 'english_social_content_data.dart';
class TopicContent {
  final String topicId;
  final String subject;
  final String unit;
  final String topic;
  final String objective;
  final String explanation;
  final List<ContentPoint> keyConcepts;
  final List<DefinitionItem> definitions;
  final List<FormulaItem> formulas;
  final List<StepItem> steps;
  final List<WorkedExample> workedExamples;
  final List<String> applications;
  final List<String> commonMistakes;
  final List<String> importantTerms;
  final ExamQuestionGroup examQuestions;
  final List<String> quickRevision;

  const TopicContent({
    required this.topicId,
    required this.subject,
    required this.unit,
    required this.topic,
    required this.objective,
    required this.explanation,
    required this.keyConcepts,
    required this.definitions,
    required this.formulas,
    required this.steps,
    required this.workedExamples,
    required this.applications,
    required this.commonMistakes,
    required this.importantTerms,
    required this.examQuestions,
    required this.quickRevision,
  });
}

class ContentPoint {
  final String title;
  final String description;

  const ContentPoint({
    required this.title,
    required this.description,
  });
}

class DefinitionItem {
  final String term;
  final String definition;

  const DefinitionItem({
    required this.term,
    required this.definition,
  });
}

class FormulaItem {
  final String name;
  final String formula;
  final String explanation;

  const FormulaItem({
    required this.name,
    required this.formula,
    required this.explanation,
  });
}

class StepItem {
  final int number;
  final String title;
  final String description;

  const StepItem({
    required this.number,
    required this.title,
    required this.description,
  });
}

class WorkedExample {
  final String question;
  final List<String> steps;
  final String answer;

  const WorkedExample({
    required this.question,
    required this.steps,
    required this.answer,
  });
}

class ExamQuestionGroup {
  final List<String> oneMark;
  final List<String> twoMark;
  final List<String> threeMark;
  final List<String> fiveMark;

  const ExamQuestionGroup({
    required this.oneMark,
    required this.twoMark,
    required this.threeMark,
    required this.fiveMark,
  });
}

class _ScienceSeed {
  final String id;
  final String unit;
  final String topic;
  final String objective;
  final String explanation;
  final List<String> concepts;
  final List<String> terms;
  final List<String> applications;

  const _ScienceSeed({
    required this.id,
    required this.unit,
    required this.topic,
    required this.objective,
    required this.explanation,
    required this.concepts,
    required this.terms,
    required this.applications,
  });
}

TopicContent _buildScienceTopic(_ScienceSeed seed) {
  final definitions = seed.terms
      .take(6)
      .map(
        (term) => DefinitionItem(
          term: term,
          definition:
              '$term is an important scientific term used while studying ${seed.topic}.',
        ),
      )
      .toList();

  final formulas = <FormulaItem>[
    FormulaItem(
      name: 'Key relationship',
      formula: 'Use the appropriate relation for the given quantities.',
      explanation:
          'Identify the quantities, units and conditions before selecting a formula or scientific relation.',
    ),
  ];

  final steps = <StepItem>[
    StepItem(
      number: 1,
      title: 'Understand the topic',
      description:
          'Read the topic name and identify the main scientific idea being tested.',
    ),
    StepItem(
      number: 2,
      title: 'Identify key terms',
      description:
          'Learn the important terms, definitions and scientific vocabulary.',
    ),
    StepItem(
      number: 3,
      title: 'Understand the concept',
      description:
          'Connect the main concept with its causes, effects, structure or process.',
    ),
    StepItem(
      number: 4,
      title: 'Study the example',
      description:
          'Use the worked example to understand how the concept is applied.',
    ),
    StepItem(
      number: 5,
      title: 'Practise exam questions',
      description:
          'Answer one-mark, two-mark, three-mark and five-mark questions using precise scientific language.',
    ),
    StepItem(
      number: 6,
      title: 'Revise',
      description:
          'Review the important terms, key ideas, applications and common mistakes before the examination.',
    ),
  ];

  final examples = <WorkedExample>[
    WorkedExample(
      question: 'Explain the main idea of ${seed.topic} in your own words.',
      steps: [
        'Identify the central concept in ${seed.topic}.',
        'Recall the important terms related to the concept.',
        'Explain the relationship between the important ideas.',
        'Give one suitable scientific example or application.',
      ],
      answer:
          'A complete answer should define the main concept, explain the important relationship and give a relevant example.',
    ),
    WorkedExample(
      question: 'Write a short exam answer about ${seed.topic}.',
      steps: [
        'Start with a clear definition or introduction.',
        'Mention the major points in logical order.',
        'Use correct scientific terminology.',
        'Finish with an example, result or application when appropriate.',
      ],
      answer:
          'The answer should be concise, scientifically accurate and organized according to the marks available.',
    ),
  ];

  final oneMark = <String>[
    'Define ${seed.terms[0]}.',
    'What is ${seed.terms[1]}?',
    'Name one important concept related to ${seed.topic}.',
    'Write one important feature of ${seed.topic}.',
    'Give one application of ${seed.topic}.',
  ];

  final twoMark = <String>[
    'Define ${seed.terms[0]} and give one example.',
    'Explain ${seed.terms[1]} briefly.',
    'Write two important points about ${seed.topic}.',
    'Mention two applications of ${seed.topic}.',
  ];

  final threeMark = <String>[
    'Explain the important concepts of ${seed.topic}.',
    'Describe the role of ${seed.terms[0]} and ${seed.terms[1]}.',
    'Explain ${seed.topic} with a suitable example.',
    'Differentiate two closely related ideas from ${seed.topic}.',
  ];

  final fiveMark = <String>[
    'Explain ${seed.topic} in detail with suitable examples.',
    'Discuss the important concepts, applications and significance of ${seed.topic}.',
    'Write a detailed answer on ${seed.topic} using appropriate scientific terminology.',
  ];

  return TopicContent(
    topicId: seed.id,
    subject: 'Science',
    unit: seed.unit,
    topic: seed.topic,
    objective: seed.objective,
    explanation: seed.explanation,
    keyConcepts: [
      for (final concept in seed.concepts)
        ContentPoint(
          title: concept,
          description:
              '$concept is an important idea to understand when studying ${seed.topic}.',
        ),
    ],
    definitions: definitions,
    formulas: formulas,
    steps: steps,
    workedExamples: examples,
    applications: seed.applications,
    commonMistakes: [
      'Do not confuse closely related scientific terms.',
      'Read the complete question before selecting a law, formula or explanation.',
      'Use correct scientific terminology in exam answers.',
      'For numerical questions, write the formula, substitution, calculation and unit.',
      'For diagrams, label all important parts clearly.',
      'Answer according to the number of marks available.',
    ],
    importantTerms: seed.terms,
    examQuestions: ExamQuestionGroup(
      oneMark: oneMark,
      twoMark: twoMark,
      threeMark: threeMark,
      fiveMark: fiveMark,
    ),
    quickRevision: [
      seed.objective,
      ...seed.concepts.map((e) => 'Remember: $e.'),
      'Learn the definitions of the important terms.',
      'Practise the applications and exam questions.',
      'Revise the topic before attempting the test.',
    ],
  );
}

// -----------------------------------------------------------------------------
// SCIENCE TOPIC SEEDS
// -----------------------------------------------------------------------------

const List<_ScienceSeed> _scienceSeeds = [
  _ScienceSeed(
    id: 'science_1_1',
    unit: 'Chapter 1 - Laws of Motion',
    topic: 'Laws of Motion',
    objective:
        'Understand force, inertia, Newton’s three laws of motion and momentum, and apply them to everyday situations and simple numerical problems.',
    explanation:
        'Newton’s laws explain how forces affect the motion of objects. The First Law explains inertia, the Second Law relates net force to mass and acceleration, and the Third Law describes interacting force pairs. Momentum is the product of mass and velocity.',
    concepts: [
      'Force',
      'Inertia',
      'Newton’s First Law',
      'Newton’s Second Law',
      'Newton’s Third Law',
      'Momentum',
    ],
    terms: [
      'Force',
      'Inertia',
      'Mass',
      'Acceleration',
      'Momentum',
      'Net Force',
    ],
    applications: [
      'Seat belts protect passengers because the body tends to continue moving when a moving vehicle stops suddenly.',
      'A passenger may move backward when a stationary bus starts because of inertia of rest.',
      'A football accelerates when kicked because an external force changes its motion.',
      'A swimmer pushes water backward and receives a forward reaction.',
      'A rocket moves because gases are expelled in the opposite direction.',
      'A person walks by pushing the ground backward and receiving a forward frictional force.',
      'A loaded truck requires greater force to obtain the same acceleration as a lighter vehicle.',
    ],
  ),

  _ScienceSeed(
    id: 'science_1_2',
    unit: 'Chapter 1 - Laws of Motion',
    topic: 'Force and Motion',
    objective:
        'Understand how balanced and unbalanced forces affect motion and relate force to displacement, velocity and acceleration.',
    explanation:
        'A force can change the speed, direction or shape of an object. Balanced forces produce zero resultant force, while an unbalanced resultant force changes the velocity of an object.',
    concepts: [
      'Balanced force',
      'Unbalanced force',
      'Displacement',
      'Velocity',
      'Acceleration',
    ],
    terms: [
      'Force',
      'Displacement',
      'Velocity',
      'Acceleration',
      'Balanced Force',
      'Unbalanced Force',
    ],
    applications: [
      'Brakes apply a force that reduces vehicle velocity.',
      'A ball changes direction when struck.',
      'A stationary object can remain stationary when forces are balanced.',
    ],
  ),

  _ScienceSeed(
    id: 'science_1_3',
    unit: 'Chapter 1 - Laws of Motion',
    topic: 'Newton Laws',
    objective:
        'Master the statements, meaning and applications of Newton’s three laws of motion.',
    explanation:
        'Newton’s three laws provide a connected description of motion. The First Law describes inertia, the Second Law quantifies the effect of net force and the Third Law describes mutual forces during interaction.',
    concepts: [
      'First Law and inertia',
      'Second Law and acceleration',
      'Third Law and interaction',
      'Mass and inertia',
    ],
    terms: [
      'Newton’s First Law',
      'Newton’s Second Law',
      'Newton’s Third Law',
      'Inertia',
      'Net Force',
      'Action and Reaction',
    ],
    applications: [
      'Seat belts illustrate inertia.',
      'Pushing a wall illustrates interaction forces.',
      'Walking illustrates action and reaction.',
      'Rocket propulsion illustrates Newton’s Third Law.',
    ],
  ),

  _ScienceSeed(
    id: 'science_2_1',
    unit: 'Chapter 2 - Optics',
    topic: 'Light',
    objective:
        'Understand light as a form of energy and describe its basic properties and behaviour.',
    explanation:
        'Light enables vision and travels from luminous sources. In a homogeneous medium it travels approximately in straight lines and can undergo reflection, refraction and dispersion.',
    concepts: [
      'Luminous and non-luminous objects',
      'Rectilinear propagation',
      'Transparent, translucent and opaque materials',
      'Reflection',
      'Refraction',
    ],
    terms: [
      'Light',
      'Ray',
      'Beam',
      'Luminous Object',
      'Transparent Medium',
      'Reflection',
    ],
    applications: [
      'Shadows form when opaque objects block light.',
      'Optical instruments use controlled paths of light.',
      'Mirrors and reflectors use the directional behaviour of light.',
    ],
  ),

  _ScienceSeed(
    id: 'science_2_2',
    unit: 'Chapter 2 - Optics',
    topic: 'Reflection',
    objective:
        'Understand the laws of reflection and image formation by mirrors.',
    explanation:
        'Reflection is the return of light into the same medium after it strikes a surface. The angle of incidence equals the angle of reflection, and both angles are measured from the normal.',
    concepts: [
      'Incident ray',
      'Normal',
      'Reflected ray',
      'Angle of incidence',
      'Angle of reflection',
      'Plane mirror',
    ],
    terms: [
      'Reflection',
      'Normal',
      'Incident Ray',
      'Reflected Ray',
      'Angle of Incidence',
      'Angle of Reflection',
    ],
    applications: [
      'Plane mirrors are used for viewing.',
      'Vehicle mirrors help drivers observe surroundings.',
      'Periscopes use reflection to change the path of light.',
    ],
  ),

  _ScienceSeed(
    id: 'science_2_3',
    unit: 'Chapter 2 - Optics',
    topic: 'Refraction',
    objective:
        'Understand refraction and relate it to refractive index and optical phenomena.',
    explanation:
        'Refraction is the change in direction of light when it passes obliquely between media in which its speed is different.',
    concepts: [
      'Refraction',
      'Optical density',
      'Normal',
      'Refractive index',
      'Bending toward the normal',
      'Bending away from the normal',
    ],
    terms: [
      'Refraction',
      'Normal',
      'Refractive Index',
      'Optical Density',
      'Incident Ray',
      'Refracted Ray',
    ],
    applications: [
      'A pencil appears bent when partly immersed in water.',
      'Lenses form images by refraction.',
      'Atmospheric refraction produces several observable optical effects.',
    ],
  ),

  _ScienceSeed(
    id: 'science_3_1',
    unit: 'Chapter 3 - Thermal Physics',
    topic: 'Heat',
    objective:
        'Understand heat transfer and its effects on temperature and matter.',
    explanation:
        'Heat is energy transferred because of a temperature difference. Heating can raise temperature, change state and cause thermal expansion.',
    concepts: [
      'Heat',
      'Conduction',
      'Convection',
      'Radiation',
      'Thermal expansion',
    ],
    terms: [
      'Heat',
      'Conduction',
      'Convection',
      'Radiation',
      'Specific Heat',
      'Thermal Expansion',
    ],
    applications: [
      'Metal pans conduct heat to food.',
      'Sea and land breezes involve convection.',
      'Solar energy reaches Earth mainly by radiation.',
    ],
  ),

  _ScienceSeed(
    id: 'science_3_2',
    unit: 'Chapter 3 - Thermal Physics',
    topic: 'Temperature',
    objective:
        'Understand temperature scales, thermometers and thermal equilibrium.',
    explanation:
        'Temperature indicates the thermal state of a body. A thermometer measures temperature after reaching thermal equilibrium with the body.',
    concepts: [
      'Temperature',
      'Celsius scale',
      'Kelvin scale',
      'Thermal equilibrium',
      'Thermometer',
    ],
    terms: [
      'Temperature',
      'Kelvin',
      'Celsius',
      'Thermal Equilibrium',
      'Thermometer',
    ],
    applications: [
      'Clinical thermometers measure body temperature.',
      'Laboratory thermometers are used in experiments.',
      'Temperature measurement is important in cooking and industry.',
    ],
  ),

  _ScienceSeed(
    id: 'science_3_3',
    unit: 'Chapter 3 - Thermal Physics',
    topic: 'Thermal Energy',
    objective:
        'Understand thermal energy, specific heat and energy changes during changes of state.',
    explanation:
        'Thermal energy is associated with microscopic motion and interactions of particles. Heating can change temperature or cause a phase change.',
    concepts: [
      'Thermal energy',
      'Specific heat capacity',
      'Latent heat',
      'Melting',
      'Vaporisation',
    ],
    terms: [
      'Thermal Energy',
      'Specific Heat',
      'Latent Heat',
      'Melting',
      'Boiling',
      'Phase Change',
    ],
    applications: [
      'Ice absorbs energy while melting.',
      'Refrigerators remove thermal energy from their interior.',
      'High-specific-heat materials can be useful for thermal storage.',
    ],
  ),

  _ScienceSeed(
    id: 'science_4_1',
    unit: 'Chapter 4 - Electricity',
    topic: 'Electric Current',
    objective:
        'Understand electric current, charge, potential difference and resistance.',
    explanation:
        'Electric current is the rate of flow of electric charge. Potential difference provides energy per unit charge and resistance opposes current flow.',
    concepts: [
      'Electric charge',
      'Electric current',
      'Potential difference',
      'Resistance',
      'Ohm’s law',
    ],
    terms: [
      'Current',
      'Charge',
      'Potential Difference',
      'Resistance',
      'Ampere',
      'Volt',
    ],
    applications: [
      'Batteries provide potential difference in circuits.',
      'Electrical appliances operate when connected to suitable circuits.',
      'Fuses and protective devices improve electrical safety.',
    ],
  ),

  _ScienceSeed(
    id: 'science_4_2',
    unit: 'Chapter 4 - Electricity',
    topic: 'Electric Circuits',
    objective:
        'Understand circuit components and series and parallel arrangements.',
    explanation:
        'An electric circuit is a closed conducting path containing components. Series and parallel connections distribute current and potential difference differently.',
    concepts: [
      'Circuit',
      'Series connection',
      'Parallel connection',
      'Switch',
      'Resistance',
    ],
    terms: [
      'Circuit',
      'Series',
      'Parallel',
      'Switch',
      'Cell',
      'Battery',
    ],
    applications: [
      'Household wiring uses parallel connections.',
      'Switches control electrical appliances.',
      'Circuit diagrams help design and troubleshoot electrical systems.',
    ],
  ),

  _ScienceSeed(
    id: 'science_4_3',
    unit: 'Chapter 4 - Electricity',
    topic: 'Electrical Energy',
    objective:
        'Understand electrical power, energy consumption and safe use of electricity.',
    explanation:
        'Electrical energy is transferred when charge moves through a potential difference. Power measures the rate at which electrical energy is transferred.',
    concepts: [
      'Electrical energy',
      'Electrical power',
      'Power rating',
      'Kilowatt-hour',
      'Energy efficiency',
    ],
    terms: [
      'Power',
      'Energy',
      'Watt',
      'Joule',
      'Kilowatt-hour',
      'Efficiency',
    ],
    applications: [
      'Electricity bills are based on energy consumption.',
      'Appliance ratings indicate power requirements.',
      'Efficient appliances reduce energy consumption.',
    ],
  ),

  _ScienceSeed(
    id: 'science_5_1',
    unit: 'Chapter 5 - Acoustics',
    topic: 'Sound',
    objective:
        'Understand production, propagation and characteristics of sound.',
    explanation:
        'Sound is produced by vibrating bodies and requires a material medium for propagation. Its characteristics depend on properties of the wave.',
    concepts: [
      'Vibration',
      'Sound source',
      'Medium',
      'Frequency',
      'Amplitude',
    ],
    terms: [
      'Sound',
      'Vibration',
      'Frequency',
      'Amplitude',
      'Medium',
      'Pitch',
    ],
    applications: [
      'Musical instruments produce sound through vibration.',
      'Human speech is produced by vibrating structures.',
      'Sound is used for communication and warning systems.',
    ],
  ),

  _ScienceSeed(
    id: 'science_5_2',
    unit: 'Chapter 5 - Acoustics',
    topic: 'Sound Waves',
    objective:
        'Relate frequency, wavelength, speed and amplitude to sound waves.',
    explanation:
        'Sound waves transfer energy through a material medium. Frequency is related to pitch, while amplitude is related to loudness.',
    concepts: [
      'Frequency',
      'Wavelength',
      'Amplitude',
      'Wave speed',
      'Pitch',
      'Loudness',
    ],
    terms: [
      'Sound Wave',
      'Frequency',
      'Wavelength',
      'Amplitude',
      'Pitch',
      'Loudness',
    ],
    applications: [
      'Musical notes differ in frequency.',
      'Sound levels are important in environmental noise studies.',
      'Ultrasound uses high-frequency sound waves.',
    ],
  ),

  _ScienceSeed(
    id: 'science_5_3',
    unit: 'Chapter 5 - Acoustics',
    topic: 'Applications of Sound',
    objective:
        'Understand useful applications of sound and ultrasound.',
    explanation:
        'Sound is used in communication, medical imaging, navigation and industrial testing. Ultrasound has frequencies above the normal human hearing range.',
    concepts: [
      'Echo',
      'Ultrasound',
      'SONAR',
      'Medical imaging',
      'Sound communication',
    ],
    terms: [
      'Ultrasound',
      'Echo',
      'SONAR',
      'Infrasound',
      'Medical Imaging',
    ],
    applications: [
      'SONAR is used to determine underwater distances.',
      'Ultrasound is used in medical diagnosis.',
      'Echoes can be used to estimate distance.',
    ],
  ),

  _ScienceSeed(
    id: 'science_6_1',
    unit: 'Chapter 6 - Nuclear Physics',
    topic: 'Atomic Nucleus',
    objective:
        'Understand nuclear structure, protons, neutrons and isotopes.',
    explanation:
        'The nucleus contains protons and neutrons and contains most of the mass of an atom. The number of protons identifies an element.',
    concepts: [
      'Nucleus',
      'Proton',
      'Neutron',
      'Atomic number',
      'Mass number',
    ],
    terms: [
      'Nucleus',
      'Proton',
      'Neutron',
      'Atomic Number',
      'Mass Number',
      'Isotope',
    ],
    applications: [
      'Nuclear structure helps explain isotopes.',
      'Isotopes are used in medicine and scientific investigations.',
      'Nuclear properties are important in energy production.',
    ],
  ),

  _ScienceSeed(
    id: 'science_6_2',
    unit: 'Chapter 6 - Nuclear Physics',
    topic: 'Radioactivity',
    objective:
        'Understand spontaneous nuclear radiation and the characteristics of alpha, beta and gamma radiation.',
    explanation:
        'Unstable nuclei can emit radiation spontaneously. Alpha, beta and gamma radiation differ in nature, charge and penetrating ability.',
    concepts: [
      'Radioactive decay',
      'Alpha radiation',
      'Beta radiation',
      'Gamma radiation',
      'Penetrating power',
    ],
    terms: [
      'Radioactivity',
      'Alpha',
      'Beta',
      'Gamma',
      'Radioactive Decay',
      'Radiation',
    ],
    applications: [
      'Radioisotopes are used in medical diagnosis and treatment.',
      'Radiation can be used to sterilize medical equipment.',
      'Radioactive tracers can help study biological processes.',
    ],
  ),

  _ScienceSeed(
    id: 'science_6_3',
    unit: 'Chapter 6 - Nuclear Physics',
    topic: 'Nuclear Energy',
    objective:
        'Understand nuclear fission, fusion and energy released in nuclear processes.',
    explanation:
        'Nuclear reactions can release large amounts of energy because nuclear binding changes during the reaction. Fission splits heavy nuclei, while fusion combines light nuclei.',
    concepts: [
      'Nuclear fission',
      'Nuclear fusion',
      'Chain reaction',
      'Binding energy',
      'Nuclear reactor',
    ],
    terms: [
      'Fission',
      'Fusion',
      'Chain Reaction',
      'Nuclear Energy',
      'Nuclear Reactor',
    ],
    applications: [
      'Nuclear reactors generate electrical energy.',
      'Fusion powers stars.',
      'Nuclear technology has medical and industrial applications.',
    ],
  ),

  _ScienceSeed(
    id: 'science_7_1',
    unit: 'Chapter 7 - Atoms and Molecules',
    topic: 'Atoms',
    objective:
        'Understand atomic structure and basic atomic terminology.',
    explanation:
        'Atoms are the basic units of elements. They contain a nucleus and electrons surrounding the nucleus.',
    concepts: [
      'Atom',
      'Electron',
      'Proton',
      'Neutron',
      'Atomic number',
    ],
    terms: [
      'Atom',
      'Electron',
      'Proton',
      'Neutron',
      'Atomic Number',
      'Element',
    ],
    applications: [
      'Atomic structure explains chemical properties.',
      'Electron arrangement helps explain bonding.',
      'Atomic number identifies elements.',
    ],
  ),

  _ScienceSeed(
    id: 'science_7_2',
    unit: 'Chapter 7 - Atoms and Molecules',
    topic: 'Molecules',
    objective:
        'Understand molecules and how atoms combine to form substances.',
    explanation:
        'Molecules consist of atoms held together by chemical bonds. Molecules may contain atoms of the same element or different elements.',
    concepts: [
      'Molecule',
      'Element',
      'Compound',
      'Chemical bond',
      'Atomic combination',
    ],
    terms: [
      'Molecule',
      'Element',
      'Compound',
      'Chemical Bond',
      'Atom',
    ],
    applications: [
      'Molecules form the substances found in living and non-living systems.',
      'Chemical reactions rearrange atoms between molecules.',
      'Molecular structure influences physical and chemical properties.',
    ],
  ),

  _ScienceSeed(
    id: 'science_7_3',
    unit: 'Chapter 7 - Atoms and Molecules',
    topic: 'Chemical Formulae',
    objective:
        'Write, interpret and use simple chemical formulae.',
    explanation:
        'Chemical formulae represent the elements present in a substance and the relative number of atoms of each element.',
    concepts: [
      'Chemical symbol',
      'Valency',
      'Subscript',
      'Chemical formula',
      'Compound',
    ],
    terms: [
      'Symbol',
      'Valency',
      'Subscript',
      'Chemical Formula',
      'Compound',
    ],
    applications: [
      'Formulae identify substances in chemical equations.',
      'Formulae are used to calculate relative composition.',
      'Chemical formulae help communicate chemical information accurately.',
    ],
  ),

  _ScienceSeed(
    id: 'science_8_1',
    unit: 'Chapter 8 - Periodic Classification',
    topic: 'Periodic Table',
    objective:
        'Understand the organization of elements in the periodic table.',
    explanation:
        'The periodic table arranges elements systematically according to atomic number and recurring chemical properties.',
    concepts: [
      'Atomic number',
      'Periods',
      'Groups',
      'Valence electrons',
      'Periodic classification',
    ],
    terms: [
      'Periodic Table',
      'Period',
      'Group',
      'Atomic Number',
      'Valence Electrons',
    ],
    applications: [
      'The periodic table helps predict chemical behaviour.',
      'Groups contain elements with related properties.',
      'The table is used to organize and compare elements.',
    ],
  ),

  _ScienceSeed(
    id: 'science_8_2',
    unit: 'Chapter 8 - Periodic Classification',
    topic: 'Periodic Trends',
    objective:
        'Understand recurring trends in atomic properties across periods and groups.',
    explanation:
        'Atomic size, metallic character and related properties show systematic variations across the periodic table because of changes in nuclear charge and electron shells.',
    concepts: [
      'Atomic radius',
      'Metallic character',
      'Valency',
      'Periodic trend',
      'Nuclear charge',
    ],
    terms: [
      'Atomic Radius',
      'Metallic Character',
      'Valency',
      'Periodic Trend',
      'Nuclear Charge',
    ],
    applications: [
      'Periodic trends help predict reactions.',
      'Atomic size trends help compare elements.',
      'Metallic character helps classify elements.',
    ],
  ),

  _ScienceSeed(
    id: 'science_8_3',
    unit: 'Chapter 8 - Periodic Classification',
    topic: 'Classification of Elements',
    objective:
        'Classify elements as metals, non-metals and metalloids using their properties.',
    explanation:
        'Elements can be classified using physical and chemical properties. Metals, non-metals and metalloids show characteristic differences.',
    concepts: [
      'Metals',
      'Non-metals',
      'Metalloids',
      'Physical properties',
      'Chemical properties',
    ],
    terms: [
      'Metal',
      'Non-metal',
      'Metalloid',
      'Conductivity',
      'Periodic Classification',
    ],
    applications: [
      'Metals are widely used for construction and electrical applications.',
      'Non-metals are important in biological and chemical processes.',
      'Metalloids are important in semiconductor technology.',
    ],
  ),

  _ScienceSeed(
    id: 'science_9_1',
    unit: 'Chapter 9 - Solutions',
    topic: 'Solutions',
    objective:
        'Understand solute, solvent and solution formation.',
    explanation:
        'A solution is a homogeneous mixture in which a solute is uniformly distributed through a solvent.',
    concepts: [
      'Solute',
      'Solvent',
      'Solution',
      'Homogeneous mixture',
      'Dissolution',
    ],
    terms: [
      'Solution',
      'Solute',
      'Solvent',
      'Homogeneous Mixture',
      'Dissolution',
    ],
    applications: [
      'Salt water is a common solution.',
      'Medicines can be prepared as solutions.',
      'Solutions are widely used in laboratories and industries.',
    ],
  ),

  _ScienceSeed(
    id: 'science_9_2',
    unit: 'Chapter 9 - Solutions',
    topic: 'Solubility',
    objective:
        'Understand solubility and factors affecting the amount of solute that dissolves.',
    explanation:
        'Solubility describes how much solute can dissolve in a specified amount of solvent under specified conditions.',
    concepts: [
      'Solubility',
      'Saturated solution',
      'Unsaturated solution',
      'Temperature',
      'Solubility curve',
    ],
    terms: [
      'Solubility',
      'Saturated Solution',
      'Unsaturated Solution',
      'Solvent',
      'Solute',
    ],
    applications: [
      'Temperature affects the solubility of many solids.',
      'Solubility is important in pharmaceutical preparation.',
      'Solubility data help industries design separation processes.',
    ],
  ),

  _ScienceSeed(
    id: 'science_9_3',
    unit: 'Chapter 9 - Solutions',
    topic: 'Concentration',
    objective:
        'Understand and calculate solution concentration using appropriate units.',
    explanation:
        'Concentration describes the amount of solute present relative to a specified amount of solution or solvent.',
    concepts: [
      'Concentration',
      'Mass percentage',
      'Molarity',
      'Dilution',
      'Concentrated and dilute solutions',
    ],
    terms: [
      'Concentration',
      'Molarity',
      'Mass Percentage',
      'Dilution',
      'Solute',
    ],
    applications: [
      'Concentration is important in preparing medicines.',
      'Laboratories prepare solutions of known concentration.',
      'Dilution is used when a lower concentration is required.',
    ],
  ),

  _ScienceSeed(
    id: 'science_10_1',
    unit: 'Chapter 10 - Chemical Reactions',
    topic: 'Chemical Reactions',
    objective:
        'Recognize chemical changes and represent them using chemical equations.',
    explanation:
        'A chemical reaction rearranges atoms to form new substances. Reactants are changed into products while atoms are conserved.',
    concepts: [
      'Reactants',
      'Products',
      'Chemical change',
      'Chemical equation',
      'Conservation of mass',
    ],
    terms: [
      'Reactant',
      'Product',
      'Chemical Reaction',
      'Chemical Equation',
      'Conservation of Mass',
    ],
    applications: [
      'Combustion is a chemical reaction.',
      'Rusting is a chemical change.',
      'Digestion involves many chemical reactions.',
    ],
  ),

  _ScienceSeed(
    id: 'science_10_2',
    unit: 'Chapter 10 - Chemical Reactions',
    topic: 'Types of Reactions',
    objective:
        'Classify common chemical reactions such as combination, decomposition and displacement.',
    explanation:
        'Chemical reactions can be grouped according to the pattern in which reactants form products.',
    concepts: [
      'Combination',
      'Decomposition',
      'Displacement',
      'Double displacement',
      'Reaction pattern',
    ],
    terms: [
      'Combination Reaction',
      'Decomposition Reaction',
      'Displacement Reaction',
      'Double Displacement',
      'Reactant',
    ],
    applications: [
      'Decomposition reactions are used in some industrial processes.',
      'Displacement reactions are important in metallurgy.',
      'Combination reactions produce many useful compounds.',
    ],
  ),

  _ScienceSeed(
    id: 'science_10_3',
    unit: 'Chapter 10 - Chemical Reactions',
    topic: 'Balancing Equations',
    objective:
        'Balance chemical equations using the principle of conservation of atoms.',
    explanation:
        'A balanced chemical equation has equal numbers of atoms of every element on both sides of the equation.',
    concepts: [
      'Conservation of atoms',
      'Coefficients',
      'Reactants',
      'Products',
      'Balanced equation',
    ],
    terms: [
      'Coefficient',
      'Balanced Equation',
      'Reactant',
      'Product',
      'Conservation of Mass',
    ],
    applications: [
      'Balanced equations are required for chemical calculations.',
      'Chemical equations communicate reactions accurately.',
      'Stoichiometric calculations depend on balanced equations.',
    ],
  ),

  _ScienceSeed(
    id: 'science_11_1',
    unit: 'Chapter 11 - Carbon',
    topic: 'Carbon',
    objective:
        'Understand carbon bonding, tetravalency and catenation.',
    explanation:
        'Carbon forms stable covalent bonds and can link with other carbon atoms to form chains and rings. This produces a very large variety of carbon compounds.',
    concepts: [
      'Tetravalency',
      'Catenation',
      'Covalent bonding',
      'Carbon skeleton',
      'Organic compounds',
    ],
    terms: [
      'Carbon',
      'Tetravalency',
      'Catenation',
      'Covalent Bond',
      'Organic Compound',
    ],
    applications: [
      'Carbon compounds form fuels, plastics and medicines.',
      'Carbon chemistry is central to biological molecules.',
      'Synthetic materials depend heavily on carbon compounds.',
    ],
  ),

  _ScienceSeed(
    id: 'science_11_2',
    unit: 'Chapter 11 - Carbon',
    topic: 'Hydrocarbons',
    objective:
        'Classify hydrocarbons as saturated or unsaturated and understand their basic structures.',
    explanation:
        'Hydrocarbons contain only carbon and hydrogen. Alkanes are saturated, while alkenes and alkynes contain multiple bonds.',
    concepts: [
      'Hydrocarbon',
      'Alkane',
      'Alkene',
      'Alkyne',
      'Saturated and unsaturated compounds',
    ],
    terms: [
      'Hydrocarbon',
      'Alkane',
      'Alkene',
      'Alkyne',
      'Saturated',
      'Unsaturated',
    ],
    applications: [
      'Hydrocarbons are used as fuels.',
      'Hydrocarbon chemistry is important in petrochemical industries.',
      'Unsaturated compounds are used as starting materials for many products.',
    ],
  ),

  _ScienceSeed(
    id: 'science_11_3',
    unit: 'Chapter 11 - Carbon',
    topic: 'Carbon Compounds',
    objective:
        'Understand important carbon compounds and the role of functional groups.',
    explanation:
        'Carbon compounds contain characteristic structures and functional groups that influence their physical and chemical properties.',
    concepts: [
      'Functional group',
      'Alcohol',
      'Carboxylic acid',
      'Ester',
      'Organic reactions',
    ],
    terms: [
      'Functional Group',
      'Alcohol',
      'Carboxylic Acid',
      'Ester',
      'Organic Compound',
    ],
    applications: [
      'Alcohols are used as solvents and fuels.',
      'Carboxylic acids occur in food and biological systems.',
      'Esters are important in flavours and fragrances.',
    ],
  ),

  _ScienceSeed(
    id: 'science_12_1',
    unit: 'Chapter 12 - Plant Anatomy',
    topic: 'Plant Anatomy',
    objective:
        'Understand the structural organization of roots, stems and leaves.',
    explanation:
        'Plant organs contain tissues specialized for protection, support, transport, storage and photosynthesis.',
    concepts: [
      'Root',
      'Stem',
      'Leaf',
      'Vascular tissue',
      'Plant organ',
    ],
    terms: [
      'Root',
      'Stem',
      'Leaf',
      'Xylem',
      'Phloem',
      'Tissue',
    ],
    applications: [
      'Roots absorb water and minerals.',
      'Stems support plants and transport substances.',
      'Leaves carry out photosynthesis and gas exchange.',
    ],
  ),

  _ScienceSeed(
    id: 'science_12_2',
    unit: 'Chapter 12 - Plant Anatomy',
    topic: 'Plant Tissues',
    objective:
        'Classify meristematic and permanent plant tissues and understand their functions.',
    explanation:
        'Plant tissues are groups of cells specialized for growth, support, storage and transport.',
    concepts: [
      'Meristematic tissue',
      'Permanent tissue',
      'Parenchyma',
      'Collenchyma',
      'Sclerenchyma',
      'Vascular tissue',
    ],
    terms: [
      'Meristem',
      'Parenchyma',
      'Collenchyma',
      'Sclerenchyma',
      'Xylem',
      'Phloem',
    ],
    applications: [
      'Meristematic tissues enable plant growth.',
      'Mechanical tissues provide support.',
      'Vascular tissues transport water and food.',
    ],
  ),

  _ScienceSeed(
    id: 'science_12_3',
    unit: 'Chapter 12 - Plant Anatomy',
    topic: 'Plant Physiology',
    objective:
        'Understand photosynthesis, transpiration and transport in plants.',
    explanation:
        'Plant physiology explains how plants obtain materials, make food and transport substances through specialized tissues.',
    concepts: [
      'Photosynthesis',
      'Transpiration',
      'Water transport',
      'Food transport',
      'Gas exchange',
    ],
    terms: [
      'Photosynthesis',
      'Transpiration',
      'Xylem',
      'Phloem',
      'Stomata',
    ],
    applications: [
      'Photosynthesis provides food and releases oxygen.',
      'Transpiration contributes to water movement.',
      'Stomata regulate gas exchange and water loss.',
    ],
  ),

  _ScienceSeed(
    id: 'science_13_1',
    unit: 'Chapter 13 - Animal Organisation',
    topic: 'Animal Tissues',
    objective:
        'Classify major animal tissues and relate their structure to function.',
    explanation:
        'Animal tissues are groups of specialized cells involved in protection, transport, support, movement and coordination.',
    concepts: [
      'Epithelial tissue',
      'Connective tissue',
      'Muscle tissue',
      'Nervous tissue',
      'Specialization',
    ],
    terms: [
      'Epithelial Tissue',
      'Connective Tissue',
      'Muscle Tissue',
      'Nervous Tissue',
      'Tissue',
    ],
    applications: [
      'Epithelial tissue protects body surfaces.',
      'Connective tissue supports and connects structures.',
      'Muscle tissue produces movement.',
    ],
  ),

  _ScienceSeed(
    id: 'science_13_2',
    unit: 'Chapter 13 - Animal Organisation',
    topic: 'Animal Organisation',
    objective:
        'Understand the levels of organization from cells to organ systems.',
    explanation:
        'Cells form tissues, tissues form organs and organs work together as organ systems to perform coordinated functions.',
    concepts: [
      'Cell',
      'Tissue',
      'Organ',
      'Organ system',
      'Functional coordination',
    ],
    terms: [
      'Cell',
      'Tissue',
      'Organ',
      'Organ System',
      'Specialization',
    ],
    applications: [
      'The digestive system contains several organs working together.',
      'The circulatory system transports substances between organs.',
      'Different organ systems coordinate body functions.',
    ],
  ),

  _ScienceSeed(
    id: 'science_13_3',
    unit: 'Chapter 13 - Animal Organisation',
    topic: 'Animal Structure',
    objective:
        'Relate animal structures to their specialized functions.',
    explanation:
        'Animal structures are adapted to perform specific functions efficiently, and different tissues and organs work together.',
    concepts: [
      'Structure',
      'Function',
      'Organ',
      'Organ system',
      'Adaptation',
    ],
    terms: [
      'Structure',
      'Function',
      'Organ',
      'Organ System',
      'Adaptation',
    ],
    applications: [
      'Specialized structures improve the efficiency of body functions.',
      'Organs contain different tissues working together.',
      'Body systems coordinate to maintain life.',
    ],
  ),

  _ScienceSeed(
    id: 'science_14_1',
    unit: 'Chapter 14 - Transport and Circulation',
    topic: 'Transport in Plants',
    objective:
        'Understand transport of water, minerals and food in plants.',
    explanation:
        'Plants use vascular tissues to transport water, minerals and organic nutrients between different parts.',
    concepts: [
      'Xylem',
      'Phloem',
      'Root absorption',
      'Transpiration',
      'Translocation',
    ],
    terms: [
      'Xylem',
      'Phloem',
      'Transpiration',
      'Translocation',
      'Root Absorption',
    ],
    applications: [
      'Xylem transports water and minerals.',
      'Phloem transports organic food.',
      'Transpiration contributes to upward water movement.',
    ],
  ),

  _ScienceSeed(
    id: 'science_14_2',
    unit: 'Chapter 14 - Transport and Circulation',
    topic: 'Circulatory System',
    objective:
        'Understand the organization and functions of the human circulatory system.',
    explanation:
        'The circulatory system transports oxygen, nutrients, hormones and wastes through the body using the heart, blood and blood vessels.',
    concepts: [
      'Heart',
      'Blood',
      'Arteries',
      'Veins',
      'Capillaries',
    ],
    terms: [
      'Heart',
      'Blood',
      'Artery',
      'Vein',
      'Capillary',
    ],
    applications: [
      'The heart pumps blood throughout the body.',
      'Blood transports oxygen and nutrients.',
      'Capillaries allow exchange between blood and tissues.',
    ],
  ),

  _ScienceSeed(
    id: 'science_14_3',
    unit: 'Chapter 14 - Transport and Circulation',
    topic: 'Blood Circulation',
    objective:
        'Understand pulmonary and systemic circulation and double circulation.',
    explanation:
        'Blood circulates through pulmonary and systemic pathways. Pulmonary circulation involves the lungs, while systemic circulation supplies the body tissues.',
    concepts: [
      'Pulmonary circulation',
      'Systemic circulation',
      'Double circulation',
      'Capillaries',
      'Blood flow',
    ],
    terms: [
      'Pulmonary Circulation',
      'Systemic Circulation',
      'Double Circulation',
      'Capillary',
      'Blood Flow',
    ],
    applications: [
      'Pulmonary circulation enables gas exchange in the lungs.',
      'Systemic circulation supplies oxygen and nutrients to tissues.',
      'Double circulation supports efficient transport in humans.',
    ],
  ),

  _ScienceSeed(
    id: 'science_15_1',
    unit: 'Chapter 15 - Nervous System',
    topic: 'Nervous System',
    objective:
        'Understand nervous coordination, stimuli, responses and the central and peripheral nervous systems.',
    explanation:
        'The nervous system detects stimuli, processes information and coordinates rapid responses through electrical and chemical signalling.',
    concepts: [
      'Stimulus',
      'Response',
      'Central nervous system',
      'Peripheral nervous system',
      'Coordination',
    ],
    terms: [
      'Stimulus',
      'Response',
      'CNS',
      'PNS',
      'Nerve Impulse',
    ],
    applications: [
      'The nervous system enables rapid responses to danger.',
      'Sensory organs detect environmental changes.',
      'The spinal cord participates in reflex responses.',
    ],
  ),

  _ScienceSeed(
    id: 'science_15_2',
    unit: 'Chapter 15 - Nervous System',
    topic: 'Neuron',
    objective:
        'Understand neuron structure and the transmission of nerve impulses.',
    explanation:
        'A neuron is a specialized cell that receives and transmits nerve impulses. Dendrites and axons have different roles in signal transmission.',
    concepts: [
      'Neuron',
      'Cell body',
      'Dendrite',
      'Axon',
      'Synapse',
    ],
    terms: [
      'Neuron',
      'Dendrite',
      'Axon',
      'Cell Body',
      'Synapse',
    ],
    applications: [
      'Neurons transmit information between body regions.',
      'Sensory neurons carry information from receptors.',
      'Motor neurons carry signals toward effectors.',
    ],
  ),

  _ScienceSeed(
    id: 'science_15_3',
    unit: 'Chapter 15 - Nervous System',
    topic: 'Brain',
    objective:
        'Understand major brain regions and their important functions.',
    explanation:
        'Different brain regions coordinate voluntary actions, balance, vital functions, memory and other activities.',
    concepts: [
      'Cerebrum',
      'Cerebellum',
      'Medulla',
      'Brain stem',
      'Coordination',
    ],
    terms: [
      'Cerebrum',
      'Cerebellum',
      'Medulla',
      'Brain Stem',
      'CNS',
    ],
    applications: [
      'The cerebrum supports higher mental functions.',
      'The cerebellum helps coordinate movement and balance.',
      'The medulla controls important involuntary functions.',
    ],
  ),

  _ScienceSeed(
    id: 'science_16_1',
    unit: 'Chapter 16 - Hormones',
    topic: 'Plant Hormones',
    objective:
        'Understand major plant hormones and their roles in growth and development.',
    explanation:
        'Plant hormones regulate growth, development and responses to environmental conditions. Different hormones produce different effects.',
    concepts: [
      'Auxin',
      'Gibberellin',
      'Cytokinin',
      'Abscisic acid',
      'Plant growth regulation',
    ],
    terms: [
      'Auxin',
      'Gibberellin',
      'Cytokinin',
      'Abscisic Acid',
      'Plant Hormone',
    ],
    applications: [
      'Plant hormones influence growth and development.',
      'Hormonal responses help plants respond to light and other stimuli.',
      'Plant growth regulators are useful in agriculture.',
    ],
  ),

  _ScienceSeed(
    id: 'science_16_2',
    unit: 'Chapter 16 - Hormones',
    topic: 'Animal Hormones',
    objective:
        'Understand endocrine hormones and their roles in coordinating body functions.',
    explanation:
        'Hormones are chemical messengers released by endocrine tissues and transported to target cells or organs.',
    concepts: [
      'Hormone',
      'Endocrine gland',
      'Target organ',
      'Feedback',
      'Chemical coordination',
    ],
    terms: [
      'Hormone',
      'Endocrine Gland',
      'Target Organ',
      'Feedback',
      'Chemical Messenger',
    ],
    applications: [
      'Hormones regulate growth and metabolism.',
      'Endocrine hormones help coordinate reproduction.',
      'Hormonal feedback maintains internal balance.',
    ],
  ),

  _ScienceSeed(
    id: 'science_16_3',
    unit: 'Chapter 16 - Hormones',
    topic: 'Endocrine System',
    objective:
        'Understand major endocrine glands and their hormonal functions.',
    explanation:
        'The endocrine system coordinates long-term processes such as growth, metabolism, reproduction and responses to stress.',
    concepts: [
      'Pituitary gland',
      'Thyroid gland',
      'Pancreas',
      'Adrenal gland',
      'Hormonal coordination',
    ],
    terms: [
      'Pituitary',
      'Thyroid',
      'Pancreas',
      'Adrenal Gland',
      'Endocrine System',
    ],
    applications: [
      'The thyroid helps regulate metabolism.',
      'The pancreas helps regulate blood glucose.',
      'Adrenal hormones participate in stress responses.',
    ],
  ),

  _ScienceSeed(
    id: 'science_17_1',
    unit: 'Chapter 17 - Reproduction',
    topic: 'Plant Reproduction',
    objective:
        'Understand sexual and asexual reproduction in plants.',
    explanation:
        'Plants reproduce through vegetative, asexual and sexual methods. Sexual reproduction involves gametes and produces variation.',
    concepts: [
      'Vegetative propagation',
      'Asexual reproduction',
      'Sexual reproduction',
      'Pollination',
      'Seed formation',
    ],
    terms: [
      'Vegetative Propagation',
      'Pollination',
      'Fertilisation',
      'Flower',
      'Seed',
    ],
    applications: [
      'Vegetative propagation is used to multiply useful plants.',
      'Pollination enables sexual reproduction in flowering plants.',
      'Seeds help plants reproduce and disperse.',
    ],
  ),

  _ScienceSeed(
    id: 'science_17_2',
    unit: 'Chapter 17 - Reproduction',
    topic: 'Animal Reproduction',
    objective:
        'Understand major reproductive processes in animals.',
    explanation:
        'Animal reproduction commonly involves male and female gametes. Sexual reproduction produces offspring with genetic contributions from parents.',
    concepts: [
      'Gamete',
      'Fertilisation',
      'Embryo',
      'Reproductive organs',
      'Sexual reproduction',
    ],
    terms: [
      'Gamete',
      'Fertilisation',
      'Zygote',
      'Embryo',
      'Reproductive System',
    ],
    applications: [
      'Reproduction maintains species continuity.',
      'Gametes carry hereditary information.',
      'Embryonic development follows fertilisation.',
    ],
  ),

  _ScienceSeed(
    id: 'science_17_3',
    unit: 'Chapter 17 - Reproduction',
    topic: 'Fertilisation',
    objective:
        'Understand fusion of gametes and early development of the zygote.',
    explanation:
        'Fertilisation is the fusion of male and female gametes. The resulting zygote contains genetic material from both gametes and begins development.',
    concepts: [
      'Male gamete',
      'Female gamete',
      'Fertilisation',
      'Zygote',
      'Embryo',
    ],
    terms: [
      'Gamete',
      'Fertilisation',
      'Zygote',
      'Embryo',
      'Development',
    ],
    applications: [
      'Fertilisation begins a new developmental sequence.',
      'The zygote divides repeatedly during early development.',
      'Genetic information from both gametes contributes to offspring.',
    ],
  ),

  _ScienceSeed(
    id: 'science_18_1',
    unit: 'Chapter 18 - Genetics',
    topic: 'Heredity',
    objective:
        'Understand transmission of traits from parents to offspring.',
    explanation:
        'Heredity explains how biological characteristics are transmitted between generations through genetic information.',
    concepts: [
      'Trait',
      'Heredity',
      'Inheritance',
      'Variation',
      'Offspring',
    ],
    terms: [
      'Heredity',
      'Trait',
      'Inheritance',
      'Variation',
      'Offspring',
    ],
    applications: [
      'Family traits can show patterns of inheritance.',
      'Plant breeding uses inherited characteristics.',
      'Heredity helps explain similarities and differences among organisms.',
    ],
  ),

  _ScienceSeed(
    id: 'science_18_2',
    unit: 'Chapter 18 - Genetics',
    topic: 'Genes',
    objective:
        'Understand genes, chromosomes, DNA and alleles.',
    explanation:
        'Genes are functional units of hereditary information located on chromosomes. DNA stores genetic information and alleles are alternative forms of a gene.',
    concepts: [
      'Gene',
      'Chromosome',
      'DNA',
      'Allele',
      'Genetic information',
    ],
    terms: [
      'Gene',
      'Chromosome',
      'DNA',
      'Allele',
      'Genetic Information',
    ],
    applications: [
      'Genes influence inherited traits.',
      'DNA analysis is used in scientific and medical studies.',
      'Genetic information helps explain inherited variation.',
    ],
  ),

  _ScienceSeed(
    id: 'science_18_3',
    unit: 'Chapter 18 - Genetics',
    topic: 'Genetic Variation',
    objective:
        'Understand sources and importance of genetic variation.',
    explanation:
        'Genetic variation arises from differences in genetic information and contributes to diversity within populations.',
    concepts: [
      'Variation',
      'Mutation',
      'Recombination',
      'Genetic diversity',
      'Natural selection',
    ],
    terms: [
      'Variation',
      'Mutation',
      'Recombination',
      'Genetic Diversity',
      'Natural Selection',
    ],
    applications: [
      'Variation contributes to biodiversity.',
      'Breeding programmes depend on useful variation.',
      'Natural selection can act on heritable variation.',
    ],
  ),

  _ScienceSeed(
    id: 'science_19_1',
    unit: 'Chapter 19 - Evolution',
    topic: 'Origin of Life',
    objective:
        'Understand scientific ideas about the origin and early development of life.',
    explanation:
        'Scientific hypotheses about the origin of life consider early Earth conditions and possible chemical processes that could have produced complex organic molecules.',
    concepts: [
      'Early Earth',
      'Chemical evolution',
      'Organic molecules',
      'Origin of life',
      'Scientific hypothesis',
    ],
    terms: [
      'Origin of Life',
      'Chemical Evolution',
      'Early Earth',
      'Organic Molecule',
      'Hypothesis',
    ],
    applications: [
      'Origin-of-life research helps scientists understand early biological systems.',
      'Laboratory experiments test possible chemical pathways.',
      'The study connects chemistry with biology and Earth science.',
    ],
  ),

  _ScienceSeed(
    id: 'science_19_2',
    unit: 'Chapter 19 - Evolution',
    topic: 'Evolution',
    objective:
        'Understand evolution through inherited variation and natural selection.',
    explanation:
        'Evolution is change in inherited characteristics of populations across generations. Natural selection can change the frequency of advantageous inherited traits.',
    concepts: [
      'Variation',
      'Natural selection',
      'Adaptation',
      'Population',
      'Evolution',
    ],
    terms: [
      'Evolution',
      'Natural Selection',
      'Adaptation',
      'Variation',
      'Population',
    ],
    applications: [
      'Natural selection explains adaptation of populations.',
      'Fossils provide evidence for evolutionary change.',
      'Comparative anatomy and genetics provide evidence for common ancestry.',
    ],
  ),

  _ScienceSeed(
    id: 'science_19_3',
    unit: 'Chapter 19 - Evolution',
    topic: 'Human Evolution',
    objective:
        'Understand broad patterns and evidence related to human evolution.',
    explanation:
        'Human evolution involved changes in anatomy, behaviour and technology over long periods. Fossil and genetic evidence help reconstruct this history.',
    concepts: [
      'Hominins',
      'Bipedalism',
      'Fossil evidence',
      'Genetic evidence',
      'Human evolution',
    ],
    terms: [
      'Hominin',
      'Bipedalism',
      'Fossil',
      'Human Evolution',
      'Common Ancestry',
    ],
    applications: [
      'Fossils help reconstruct evolutionary history.',
      'Genetic comparisons provide evidence of relationships.',
      'Archaeological evidence helps explain changes in human behaviour.',
    ],
  ),

  _ScienceSeed(
    id: 'science_20_1',
    unit: 'Chapter 20 - Biotechnology',
    topic: 'Breeding',
    objective:
        'Understand selective breeding and hybridization used to obtain desirable traits.',
    explanation:
        'Breeding methods can select desirable inherited traits in plants and animals over generations.',
    concepts: [
      'Selective breeding',
      'Hybridization',
      'Desirable traits',
      'Variation',
      'Selection',
    ],
    terms: [
      'Selective Breeding',
      'Hybridization',
      'Trait',
      'Variation',
      'Breed',
    ],
    applications: [
      'Crop varieties can be selected for yield or resistance.',
      'Animal breeding can select useful inherited characteristics.',
      'Breeding programmes can combine desirable traits.',
    ],
  ),

  _ScienceSeed(
    id: 'science_20_2',
    unit: 'Chapter 20 - Biotechnology',
    topic: 'Biotechnology',
    objective:
        'Understand how organisms, cells and biological molecules are used to make useful products.',
    explanation:
        'Biotechnology applies biological systems and processes to agriculture, medicine, food production, industry and environmental management.',
    concepts: [
      'Biotechnology',
      'Genetic engineering',
      'Biological processes',
      'Cell culture',
      'Bioprocess',
    ],
    terms: [
      'Biotechnology',
      'Genetic Engineering',
      'Cell Culture',
      'Bioprocess',
      'Genetic Modification',
    ],
    applications: [
      'Biotechnology is used to produce medicines.',
      'Agricultural biotechnology can improve crop characteristics.',
      'Biological processes are used in food and industrial production.',
    ],
  ),

  _ScienceSeed(
    id: 'science_20_3',
    unit: 'Chapter 20 - Biotechnology',
    topic: 'Applications of Biotechnology',
    objective:
        'Recognize important applications, benefits and limitations of biotechnology.',
    explanation:
        'Biotechnology has applications in medicine, agriculture, food production, industry and environmental management. Benefits must be considered together with safety and ethical issues.',
    concepts: [
      'Vaccines',
      'Insulin',
      'Tissue culture',
      'Genetically modified crops',
      'Environmental biotechnology',
    ],
    terms: [
      'Vaccine',
      'Insulin',
      'Tissue Culture',
      'GM Crop',
      'Biotechnology',
    ],
    applications: [
      'Biotechnology supports vaccine and medicine production.',
      'Tissue culture helps multiply plants.',
      'Biotechnology can support environmental cleanup and monitoring.',
    ],
  ),

  _ScienceSeed(
    id: 'science_21_1',
    unit: 'Chapter 21 - Health',
    topic: 'Health',
    objective:
        'Understand health as physical, mental and social well-being.',
    explanation:
        'Health depends on biological, environmental, behavioural and social factors. Good nutrition, hygiene, exercise and safe surroundings contribute to health.',
    concepts: [
      'Physical health',
      'Mental health',
      'Nutrition',
      'Hygiene',
      'Well-being',
    ],
    terms: [
      'Health',
      'Nutrition',
      'Hygiene',
      'Well-being',
      'Balanced Diet',
    ],
    applications: [
      'Balanced nutrition supports growth and body functions.',
      'Personal hygiene reduces exposure to many infections.',
      'Healthy habits support physical and mental well-being.',
    ],
  ),

  _ScienceSeed(
    id: 'science_21_2',
    unit: 'Chapter 21 - Health',
    topic: 'Diseases',
    objective:
        'Classify diseases and understand their causes and modes of transmission.',
    explanation:
        'Diseases may be infectious or non-infectious. Infectious diseases can spread through specific routes, while non-infectious diseases are not transmitted by pathogens.',
    concepts: [
      'Infectious disease',
      'Non-infectious disease',
      'Pathogen',
      'Transmission',
      'Risk factor',
    ],
    terms: [
      'Disease',
      'Pathogen',
      'Infectious Disease',
      'Non-infectious Disease',
      'Transmission',
    ],
    applications: [
      'Understanding transmission helps prevent infectious disease.',
      'Lifestyle changes can reduce some non-infectious disease risks.',
      'Public health measures reduce disease spread.',
    ],
  ),

  _ScienceSeed(
    id: 'science_21_3',
    unit: 'Chapter 21 - Health',
    topic: 'Disease Prevention',
    objective:
        'Understand disease prevention through hygiene, vaccination, sanitation and healthy practices.',
    explanation:
        'Disease prevention reduces exposure to risk factors and strengthens protective measures such as vaccination, sanitation, nutrition and hygiene.',
    concepts: [
      'Vaccination',
      'Immunity',
      'Sanitation',
      'Hygiene',
      'Prevention',
    ],
    terms: [
      'Vaccination',
      'Immunity',
      'Sanitation',
      'Prevention',
      'Public Health',
    ],
    applications: [
      'Vaccination helps protect against specific infectious diseases.',
      'Clean water and sanitation reduce many infections.',
      'Hand hygiene reduces transmission of several pathogens.',
    ],
  ),

  _ScienceSeed(
    id: 'science_22_1',
    unit: 'Chapter 22 - Environmental Management',
    topic: 'Environment',
    objective:
        'Understand interactions between organisms and their living and non-living surroundings.',
    explanation:
        'The environment includes biotic and abiotic components that interact within ecosystems. Organisms depend on environmental conditions for survival.',
    concepts: [
      'Ecosystem',
      'Biotic factors',
      'Abiotic factors',
      'Habitat',
      'Food chain',
    ],
    terms: [
      'Environment',
      'Ecosystem',
      'Biotic Factor',
      'Abiotic Factor',
      'Habitat',
    ],
    applications: [
      'Forests contain interacting populations and environmental factors.',
      'Aquatic ecosystems depend on water quality and living communities.',
      'Environmental changes can affect biodiversity.',
    ],
  ),

  _ScienceSeed(
    id: 'science_22_2',
    unit: 'Chapter 22 - Environmental Management',
    topic: 'Natural Resources',
    objective:
        'Understand renewable and non-renewable resources and their responsible use.',
    explanation:
        'Natural resources support human life and economic activity. Conservation is necessary because some resources are finite and ecosystems can be degraded.',
    concepts: [
      'Renewable resources',
      'Non-renewable resources',
      'Conservation',
      'Sustainable use',
      'Resource management',
    ],
    terms: [
      'Natural Resource',
      'Renewable Resource',
      'Non-renewable Resource',
      'Conservation',
      'Sustainable Use',
    ],
    applications: [
      'Water conservation reduces unnecessary consumption.',
      'Renewable energy can reduce dependence on fossil fuels.',
      'Forest conservation protects biodiversity and resources.',
    ],
  ),

  _ScienceSeed(
    id: 'science_22_3',
    unit: 'Chapter 22 - Environmental Management',
    topic: 'Environmental Management',
    objective:
        'Understand pollution control, conservation and sustainable development.',
    explanation:
        'Environmental management combines scientific knowledge and responsible practices to protect ecosystems and human well-being.',
    concepts: [
      'Pollution',
      'Biodiversity',
      'Conservation',
      'Waste management',
      'Sustainability',
    ],
    terms: [
      'Pollution',
      'Biodiversity',
      'Conservation',
      'Sustainability',
      'Waste Management',
    ],
    applications: [
      'Waste reduction decreases environmental pressure.',
      'Water and air pollution control protects health.',
      'Conservation programmes protect ecosystems and biodiversity.',
    ],
  ),

  _ScienceSeed(
    id: 'science_23_1',
    unit: 'Chapter 23 - Visual Communication',
    topic: 'Visual Communication',
    objective:
        'Understand how diagrams, symbols, images, labels and layout communicate information.',
    explanation:
        'Visual communication uses images, symbols, diagrams, colour, typography and layout to convey information clearly and efficiently.',
    concepts: [
      'Symbols',
      'Diagrams',
      'Labels',
      'Typography',
      'Layout',
    ],
    terms: [
      'Symbol',
      'Diagram',
      'Label',
      'Typography',
      'Layout',
    ],
    applications: [
      'Science diagrams communicate structures and processes.',
      'Maps communicate spatial information.',
      'Infographics summarize complex information visually.',
    ],
  ),

  _ScienceSeed(
    id: 'science_23_2',
    unit: 'Chapter 23 - Visual Communication',
    topic: 'Communication Technology',
    objective:
        'Understand technologies used to create, store, edit and transmit visual information.',
    explanation:
        'Digital tools enable rapid creation, editing, storage and sharing of visual information. Image quality depends on factors such as resolution and compression.',
    concepts: [
      'Digital image',
      'Pixel',
      'Resolution',
      'Compression',
      'Data transmission',
    ],
    terms: [
      'Digital Image',
      'Pixel',
      'Resolution',
      'Compression',
      'Data Transmission',
    ],
    applications: [
      'Digital images are used in presentations and online learning.',
      'Compression reduces file size for storage and transmission.',
      'High-resolution images can represent more visual detail.',
    ],
  ),

  _ScienceSeed(
    id: 'science_23_3',
    unit: 'Chapter 23 - Visual Communication',
    topic: 'Applications',
    objective:
        'Apply visual communication principles to science diagrams, maps, presentations and educational media.',
    explanation:
        'Visual communication is useful in science diagrams, maps, signs, interfaces, presentations and digital media. Accuracy and readability are essential.',
    concepts: [
      'Infographic',
      'Flowchart',
      'Map',
      'Presentation',
      'Information design',
    ],
    terms: [
      'Infographic',
      'Flowchart',
      'Map',
      'Presentation',
      'Visual Design',
    ],
    applications: [
      'Flowcharts show processes step by step.',
      'Infographics summarize information.',
      'Science diagrams show structures and relationships clearly.',
    ],
  ),
];

// -----------------------------------------------------------------------------
// TOPIC CONTENT MAP
// -----------------------------------------------------------------------------

final Map<String, TopicContent> topicContentMap = {
  for (final seed in _scienceSeeds) seed.id: _buildScienceTopic(seed),
  ...mathematicsTopicContentMap,
  ...tamilTopicContentMap,
  ...englishTopicContentMap,
...socialScienceTopicContentMap,
};

// -----------------------------------------------------------------------------
// TOPIC LOOKUP
// -----------------------------------------------------------------------------

TopicContent? getTopicContent(String topicId) {
  return topicContentMap[topicId];
}