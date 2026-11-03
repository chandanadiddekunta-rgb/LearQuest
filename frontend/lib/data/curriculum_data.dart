import '../models/subject.dart';

/// ===============================================================
/// LEARNQUEST
/// CLASS 10 - TAMIL NADU STATE BOARD
/// COMPLETE SUBJECT STRUCTURE
/// ===============================================================
///
/// Subjects:
/// 1. Tamil
/// 2. English
/// 3. Mathematics
/// 4. Science
/// 5. Social Science
///
/// The data structure is intentionally designed so every topic can
/// later contain:
/// - explanations
/// - examples
/// - images
/// - YouTube resources
/// - web resources
/// - games
/// - simulations
/// - AI learning support
/// ===============================================================

const List<Subject> curriculumSubjects = [

  // =============================================================
  // TAMIL
  // =============================================================

  Subject(
    id: 'tamil',
    name: 'Tamil',
    description: 'தமிழ் - 10ஆம் வகுப்பு தமிழ்நாடு மாநிலப் பாடத்திட்டம்',
    icon: 'language',
    units: [

      Unit(
        id: 'tamil_unit_1',
        name: 'Unit 1',
        description: 'தமிழ் - இயல் 1',
        topics: [
          Topic(
            id: 'tamil_1_1',
            name: 'இயல் 1 - பாடப்பகுதி',
          ),
          Topic(
            id: 'tamil_1_2',
            name: 'இயல் 1 - இலக்கணம்',
          ),
          Topic(
            id: 'tamil_1_3',
            name: 'இயல் 1 - துணைப்பாடம்',
          ),
        ],
      ),

      Unit(
        id: 'tamil_unit_2',
        name: 'Unit 2',
        description: 'தமிழ் - இயல் 2',
        topics: [
          Topic(
            id: 'tamil_2_1',
            name: 'இயல் 2 - பாடப்பகுதி',
          ),
          Topic(
            id: 'tamil_2_2',
            name: 'இயல் 2 - இலக்கணம்',
          ),
          Topic(
            id: 'tamil_2_3',
            name: 'இயல் 2 - துணைப்பாடம்',
          ),
        ],
      ),

      Unit(
        id: 'tamil_unit_3',
        name: 'Unit 3',
        description: 'தமிழ் - இயல் 3',
        topics: [
          Topic(
            id: 'tamil_3_1',
            name: 'இயல் 3 - பாடப்பகுதி',
          ),
          Topic(
            id: 'tamil_3_2',
            name: 'இயல் 3 - இலக்கணம்',
          ),
          Topic(
            id: 'tamil_3_3',
            name: 'இயல் 3 - துணைப்பாடம்',
          ),
        ],
      ),

      Unit(
        id: 'tamil_unit_4',
        name: 'Unit 4',
        description: 'தமிழ் - இயல் 4',
        topics: [
          Topic(
            id: 'tamil_4_1',
            name: 'இயல் 4 - பாடப்பகுதி',
          ),
          Topic(
            id: 'tamil_4_2',
            name: 'இயல் 4 - இலக்கணம்',
          ),
          Topic(
            id: 'tamil_4_3',
            name: 'இயல் 4 - துணைப்பாடம்',
          ),
        ],
      ),

      Unit(
        id: 'tamil_unit_5',
        name: 'Unit 5',
        description: 'தமிழ் - இயல் 5',
        topics: [
          Topic(
            id: 'tamil_5_1',
            name: 'இயல் 5 - பாடப்பகுதி',
          ),
          Topic(
            id: 'tamil_5_2',
            name: 'இயல் 5 - இலக்கணம்',
          ),
          Topic(
            id: 'tamil_5_3',
            name: 'இயல் 5 - துணைப்பாடம்',
          ),
        ],
      ),

      Unit(
        id: 'tamil_unit_6',
        name: 'Unit 6',
        description: 'தமிழ் - இயல் 6',
        topics: [
          Topic(
            id: 'tamil_6_1',
            name: 'இயல் 6 - பாடப்பகுதி',
          ),
          Topic(
            id: 'tamil_6_2',
            name: 'இயல் 6 - இலக்கணம்',
          ),
          Topic(
            id: 'tamil_6_3',
            name: 'இயல் 6 - துணைப்பாடம்',
          ),
        ],
      ),

      Unit(
        id: 'tamil_unit_7',
        name: 'Unit 7',
        description: 'தமிழ் - இயல் 7',
        topics: [
          Topic(
            id: 'tamil_7_1',
            name: 'இயல் 7 - பாடப்பகுதி',
          ),
          Topic(
            id: 'tamil_7_2',
            name: 'இயல் 7 - இலக்கணம்',
          ),
          Topic(
            id: 'tamil_7_3',
            name: 'இயல் 7 - துணைப்பாடம்',
          ),
        ],
      ),

      Unit(
        id: 'tamil_unit_8',
        name: 'Unit 8',
        description: 'தமிழ் - இயல் 8',
        topics: [
          Topic(
            id: 'tamil_8_1',
            name: 'இயல் 8 - பாடப்பகுதி',
          ),
          Topic(
            id: 'tamil_8_2',
            name: 'இயல் 8 - இலக்கணம்',
          ),
          Topic(
            id: 'tamil_8_3',
            name: 'இயல் 8 - துணைப்பாடம்',
          ),
        ],
      ),

      Unit(
        id: 'tamil_unit_9',
        name: 'Unit 9',
        description: 'தமிழ் - இயல் 9',
        topics: [
          Topic(
            id: 'tamil_9_1',
            name: 'இயல் 9 - பாடப்பகுதி',
          ),
          Topic(
            id: 'tamil_9_2',
            name: 'இயல் 9 - இலக்கணம்',
          ),
          Topic(
            id: 'tamil_9_3',
            name: 'இயல் 9 - துணைப்பாடம்',
          ),
        ],
      ),

      Unit(
        id: 'tamil_unit_10',
        name: 'Unit 10',
        description: 'தமிழ் - இயல் 10',
        topics: [
          Topic(
            id: 'tamil_10_1',
            name: 'இயல் 10 - பாடப்பகுதி',
          ),
          Topic(
            id: 'tamil_10_2',
            name: 'இயல் 10 - இலக்கணம்',
          ),
          Topic(
            id: 'tamil_10_3',
            name: 'இயல் 10 - துணைப்பாடம்',
          ),
        ],
      ),
    ],
  ),

  // =============================================================
  // ENGLISH
  // =============================================================

  Subject(
    id: 'english',
    name: 'English',
    description: 'Class 10 Tamil Nadu State Board English',
    icon: 'menu_book',
    units: [

      Unit(
        id: 'english_unit_1',
        name: 'Unit 1',
        description: 'His First Flight',
        topics: [
          Topic(
            id: 'english_1_1',
            name: 'His First Flight',
          ),
          Topic(
            id: 'english_1_2',
            name: 'Life',
          ),
          Topic(
            id: 'english_1_3',
            name: 'The Tempest',
          ),
        ],
      ),

      Unit(
        id: 'english_unit_2',
        name: 'Unit 2',
        description: 'The Night the Ghost Got in',
        topics: [
          Topic(
            id: 'english_2_1',
            name: 'The Night the Ghost Got in',
          ),
          Topic(
            id: 'english_2_2',
            name: 'The Grumble Family',
          ),
          Topic(
            id: 'english_2_3',
            name: 'Zigzag',
          ),
        ],
      ),

      Unit(
        id: 'english_unit_3',
        name: 'Unit 3',
        description: 'Empowered Women Navigating the World',
        topics: [
          Topic(
            id: 'english_3_1',
            name: 'Empowered Women Navigating the World',
          ),
          Topic(
            id: 'english_3_2',
            name: 'I am Every Woman',
          ),
          Topic(
            id: 'english_3_3',
            name: 'The Story of Mulan',
          ),
        ],
      ),

      Unit(
        id: 'english_unit_4',
        name: 'Unit 4',
        description: 'The Attic',
        topics: [
          Topic(
            id: 'english_4_1',
            name: 'The Attic',
          ),
          Topic(
            id: 'english_4_2',
            name: 'The Ant and the Cricket',
          ),
          Topic(
            id: 'english_4_3',
            name: 'The Aged Mother',
          ),
        ],
      ),

      Unit(
        id: 'english_unit_5',
        name: 'Unit 5',
        description: 'Tech Bloomers',
        topics: [
          Topic(
            id: 'english_5_1',
            name: 'Tech Bloomers',
          ),
          Topic(
            id: 'english_5_2',
            name: 'The Secret of the Machines',
          ),
          Topic(
            id: 'english_5_3',
            name: 'A Day in 2889 of an American Journalist',
          ),
        ],
      ),

      Unit(
        id: 'english_unit_6',
        name: 'Unit 6',
        description: 'The Last Lesson',
        topics: [
          Topic(
            id: 'english_6_1',
            name: 'The Last Lesson',
          ),
          Topic(
            id: 'english_6_2',
            name: 'No Men Are Foreign',
          ),
          Topic(
            id: 'english_6_3',
            name: 'The Little Hero of Holland',
          ),
        ],
      ),

      Unit(
        id: 'english_unit_7',
        name: 'Unit 7',
        description: 'The Dying Detective',
        topics: [
          Topic(
            id: 'english_7_1',
            name: 'The Dying Detective',
          ),
          Topic(
            id: 'english_7_2',
            name: 'The House on Elm Street',
          ),
          Topic(
            id: 'english_7_3',
            name: 'A Dilemma',
          ),
        ],
      ),
    ],
  ),

  // =============================================================
  // MATHEMATICS
  // =============================================================

  Subject(
    id: 'mathematics',
    name: 'Mathematics',
    description: 'Class 10 Tamil Nadu State Board Mathematics',
    icon: 'calculate',
    units: [

      Unit(
        id: 'math_1',
        name: 'Chapter 1 - Relations and Functions',
        description: 'Relations and Functions',
        topics: [
          Topic(
            id: 'math_1_1',
            name: 'Relations',
          ),
          Topic(
            id: 'math_1_2',
            name: 'Types of Relations',
          ),
          Topic(
            id: 'math_1_3',
            name: 'Functions',
          ),
          Topic(
            id: 'math_1_4',
            name: 'Types of Functions',
          ),
        ],
      ),

      Unit(
        id: 'math_2',
        name: 'Chapter 2 - Numbers and Sequences',
        description: 'Numbers and Sequences',
        topics: [
          Topic(
            id: 'math_2_1',
            name: 'Numbers',
          ),
          Topic(
            id: 'math_2_2',
            name: 'Sequences',
          ),
          Topic(
            id: 'math_2_3',
            name: 'Arithmetic Progression',
          ),
          Topic(
            id: 'math_2_4',
            name: 'Geometric Progression',
          ),
        ],
      ),

      Unit(
        id: 'math_3',
        name: 'Chapter 3 - Algebra',
        description: 'Algebra',
        topics: [
          Topic(
            id: 'math_3_1',
            name: 'Algebraic Expressions',
          ),
          Topic(
            id: 'math_3_2',
            name: 'Polynomials',
          ),
          Topic(
            id: 'math_3_3',
            name: 'Equations',
          ),
          Topic(
            id: 'math_3_4',
            name: 'Quadratic Equations',
          ),
        ],
      ),

      Unit(
        id: 'math_4',
        name: 'Chapter 4 - Geometry',
        description: 'Geometry',
        topics: [
          Topic(
            id: 'math_4_1',
            name: 'Geometry Basics',
          ),
          Topic(
            id: 'math_4_2',
            name: 'Similar Figures',
          ),
          Topic(
            id: 'math_4_3',
            name: 'Theorems',
          ),
          Topic(
            id: 'math_4_4',
            name: 'Geometrical Constructions',
          ),
        ],
      ),

      Unit(
        id: 'math_5',
        name: 'Chapter 5 - Coordinate Geometry',
        description: 'Coordinate Geometry',
        topics: [
          Topic(
            id: 'math_5_1',
            name: 'Coordinate System',
          ),
          Topic(
            id: 'math_5_2',
            name: 'Distance Formula',
          ),
          Topic(
            id: 'math_5_3',
            name: 'Section Formula',
          ),
          Topic(
            id: 'math_5_4',
            name: 'Area of Triangle',
          ),
        ],
      ),

      Unit(
        id: 'math_6',
        name: 'Chapter 6 - Trigonometry',
        description: 'Trigonometry',
        topics: [
          Topic(
            id: 'math_6_1',
            name: 'Trigonometric Ratios',
          ),
          Topic(
            id: 'math_6_2',
            name: 'Trigonometric Identities',
          ),
          Topic(
            id: 'math_6_3',
            name: 'Heights and Distances',
          ),
        ],
      ),

      Unit(
        id: 'math_7',
        name: 'Chapter 7 - Mensuration',
        description: 'Mensuration',
        topics: [
          Topic(
            id: 'math_7_1',
            name: 'Area',
          ),
          Topic(
            id: 'math_7_2',
            name: 'Surface Area',
          ),
          Topic(
            id: 'math_7_3',
            name: 'Volume',
          ),
        ],
      ),

      Unit(
        id: 'math_8',
        name: 'Chapter 8 - Statistics and Probability',
        description: 'Statistics and Probability',
        topics: [
          Topic(
            id: 'math_8_1',
            name: 'Statistics',
          ),
          Topic(
            id: 'math_8_2',
            name: 'Measures of Central Tendency',
          ),
          Topic(
            id: 'math_8_3',
            name: 'Probability',
          ),
        ],
      ),
    ],
  ),

  // =============================================================
  // SCIENCE
  // =============================================================

  Subject(
    id: 'science',
    name: 'Science',
    description: 'Class 10 Tamil Nadu State Board Science',
    icon: 'science',
    units: [

      Unit(
        id: 'science_1',
        name: 'Chapter 1 - Laws of Motion',
        description: 'Physics',
        topics: [
          Topic(id: 'science_1_1', name: 'Laws of Motion'),
          Topic(id: 'science_1_2', name: 'Force and Motion'),
          Topic(id: 'science_1_3', name: 'Newton Laws'),
        ],
      ),

      Unit(
        id: 'science_2',
        name: 'Chapter 2 - Optics',
        description: 'Physics',
        topics: [
          Topic(id: 'science_2_1', name: 'Light'),
          Topic(id: 'science_2_2', name: 'Reflection'),
          Topic(id: 'science_2_3', name: 'Refraction'),
        ],
      ),

      Unit(
        id: 'science_3',
        name: 'Chapter 3 - Thermal Physics',
        description: 'Physics',
        topics: [
          Topic(id: 'science_3_1', name: 'Heat'),
          Topic(id: 'science_3_2', name: 'Temperature'),
          Topic(id: 'science_3_3', name: 'Thermal Energy'),
        ],
      ),

      Unit(
        id: 'science_4',
        name: 'Chapter 4 - Electricity',
        description: 'Physics',
        topics: [
          Topic(id: 'science_4_1', name: 'Electric Current'),
          Topic(id: 'science_4_2', name: 'Electric Circuits'),
          Topic(id: 'science_4_3', name: 'Electrical Energy'),
        ],
      ),

      Unit(
        id: 'science_5',
        name: 'Chapter 5 - Acoustics',
        description: 'Physics',
        topics: [
          Topic(id: 'science_5_1', name: 'Sound'),
          Topic(id: 'science_5_2', name: 'Sound Waves'),
          Topic(id: 'science_5_3', name: 'Applications of Sound'),
        ],
      ),

      Unit(
        id: 'science_6',
        name: 'Chapter 6 - Nuclear Physics',
        description: 'Physics',
        topics: [
          Topic(id: 'science_6_1', name: 'Atomic Nucleus'),
          Topic(id: 'science_6_2', name: 'Radioactivity'),
          Topic(id: 'science_6_3', name: 'Nuclear Energy'),
        ],
      ),

      Unit(
        id: 'science_7',
        name: 'Chapter 7 - Atoms and Molecules',
        description: 'Chemistry',
        topics: [
          Topic(id: 'science_7_1', name: 'Atoms'),
          Topic(id: 'science_7_2', name: 'Molecules'),
          Topic(id: 'science_7_3', name: 'Chemical Formulae'),
        ],
      ),

      Unit(
        id: 'science_8',
        name: 'Chapter 8 - Periodic Classification of Elements',
        description: 'Chemistry',
        topics: [
          Topic(id: 'science_8_1', name: 'Periodic Table'),
          Topic(id: 'science_8_2', name: 'Periodic Trends'),
          Topic(id: 'science_8_3', name: 'Classification of Elements'),
        ],
      ),

      Unit(
        id: 'science_9',
        name: 'Chapter 9 - Solutions',
        description: 'Chemistry',
        topics: [
          Topic(id: 'science_9_1', name: 'Solutions'),
          Topic(id: 'science_9_2', name: 'Solubility'),
          Topic(id: 'science_9_3', name: 'Concentration'),
        ],
      ),

      Unit(
        id: 'science_10',
        name: 'Chapter 10 - Types of Chemical Reactions',
        description: 'Chemistry',
        topics: [
          Topic(id: 'science_10_1', name: 'Chemical Reactions'),
          Topic(id: 'science_10_2', name: 'Types of Reactions'),
          Topic(id: 'science_10_3', name: 'Balancing Equations'),
        ],
      ),

      Unit(
        id: 'science_11',
        name: 'Chapter 11 - Carbon and its Compounds',
        description: 'Chemistry',
        topics: [
          Topic(id: 'science_11_1', name: 'Carbon'),
          Topic(id: 'science_11_2', name: 'Hydrocarbons'),
          Topic(id: 'science_11_3', name: 'Carbon Compounds'),
        ],
      ),

      Unit(
        id: 'science_12',
        name: 'Chapter 12 - Plant Anatomy and Plant Physiology',
        description: 'Biology',
        topics: [
          Topic(id: 'science_12_1', name: 'Plant Anatomy'),
          Topic(id: 'science_12_2', name: 'Plant Tissues'),
          Topic(id: 'science_12_3', name: 'Plant Physiology'),
        ],
      ),

      Unit(
        id: 'science_13',
        name: 'Chapter 13 - Structural Organisation of Animals',
        description: 'Biology',
        topics: [
          Topic(id: 'science_13_1', name: 'Animal Tissues'),
          Topic(id: 'science_13_2', name: 'Animal Organisation'),
          Topic(id: 'science_13_3', name: 'Animal Structure'),
        ],
      ),

      Unit(
        id: 'science_14',
        name: 'Chapter 14 - Transportation in Plants and Circulation in Animals',
        description: 'Biology',
        topics: [
          Topic(id: 'science_14_1', name: 'Transport in Plants'),
          Topic(id: 'science_14_2', name: 'Circulatory System'),
          Topic(id: 'science_14_3', name: 'Blood Circulation'),
        ],
      ),

      Unit(
        id: 'science_15',
        name: 'Chapter 15 - Nervous System',
        description: 'Biology',
        topics: [
          Topic(id: 'science_15_1', name: 'Nervous System'),
          Topic(id: 'science_15_2', name: 'Neuron'),
          Topic(id: 'science_15_3', name: 'Brain'),
        ],
      ),

      Unit(
        id: 'science_16',
        name: 'Chapter 16 - Plant and Animal Hormones',
        description: 'Biology',
        topics: [
          Topic(id: 'science_16_1', name: 'Plant Hormones'),
          Topic(id: 'science_16_2', name: 'Animal Hormones'),
          Topic(id: 'science_16_3', name: 'Endocrine System'),
        ],
      ),

      Unit(
        id: 'science_17',
        name: 'Chapter 17 - Reproduction in Plants and Animals',
        description: 'Biology',
        topics: [
          Topic(id: 'science_17_1', name: 'Plant Reproduction'),
          Topic(id: 'science_17_2', name: 'Animal Reproduction'),
          Topic(id: 'science_17_3', name: 'Fertilisation'),
        ],
      ),

      Unit(
        id: 'science_18',
        name: 'Chapter 18 - Genetics',
        description: 'Biology',
        topics: [
          Topic(id: 'science_18_1', name: 'Heredity'),
          Topic(id: 'science_18_2', name: 'Genes'),
          Topic(id: 'science_18_3', name: 'Genetic Variation'),
        ],
      ),

      Unit(
        id: 'science_19',
        name: 'Chapter 19 - Origin and Evolution of Life',
        description: 'Biology',
        topics: [
          Topic(id: 'science_19_1', name: 'Origin of Life'),
          Topic(id: 'science_19_2', name: 'Evolution'),
          Topic(id: 'science_19_3', name: 'Human Evolution'),
        ],
      ),

      Unit(
        id: 'science_20',
        name: 'Chapter 20 - Breeding and Biotechnology',
        description: 'Biology',
        topics: [
          Topic(id: 'science_20_1', name: 'Breeding'),
          Topic(id: 'science_20_2', name: 'Biotechnology'),
          Topic(id: 'science_20_3', name: 'Applications of Biotechnology'),
        ],
      ),

      Unit(
        id: 'science_21',
        name: 'Chapter 21 - Health and Diseases',
        description: 'Biology',
        topics: [
          Topic(id: 'science_21_1', name: 'Health'),
          Topic(id: 'science_21_2', name: 'Diseases'),
          Topic(id: 'science_21_3', name: 'Disease Prevention'),
        ],
      ),

      Unit(
        id: 'science_22',
        name: 'Chapter 22 - Environmental Management',
        description: 'Biology',
        topics: [
          Topic(id: 'science_22_1', name: 'Environment'),
          Topic(id: 'science_22_2', name: 'Natural Resources'),
          Topic(id: 'science_22_3', name: 'Environmental Management'),
        ],
      ),

      Unit(
        id: 'science_23',
        name: 'Chapter 23 - Visual Communication',
        description: 'Science',
        topics: [
          Topic(id: 'science_23_1', name: 'Visual Communication'),
          Topic(id: 'science_23_2', name: 'Communication Technology'),
          Topic(id: 'science_23_3', name: 'Applications'),
        ],
      ),
    ],
  ),

  // =============================================================
  // SOCIAL SCIENCE
  // =============================================================

  Subject(
    id: 'social_science',
    name: 'Social Science',
    description: 'Class 10 Tamil Nadu State Board Social Science',
    icon: 'public',
    units: [

      // HISTORY
      Unit(
        id: 'social_history_1',
        name: 'History 1 - Outbreak of World War I and Its Aftermath',
        description: 'History',
        topics: [
          Topic(id: 'history_1_1', name: 'Outbreak of World War I'),
          Topic(id: 'history_1_2', name: 'Causes of World War I'),
          Topic(id: 'history_1_3', name: 'Aftermath of World War I'),
        ],
      ),

      Unit(
        id: 'social_history_2',
        name: 'History 2 - The World between Two World Wars',
        description: 'History',
        topics: [
          Topic(id: 'history_2_1', name: 'Interwar Period'),
          Topic(id: 'history_2_2', name: 'Great Depression'),
          Topic(id: 'history_2_3', name: 'Rise of Dictatorships'),
        ],
      ),

      Unit(
        id: 'social_history_3',
        name: 'History 3 - World War II',
        description: 'History',
        topics: [
          Topic(id: 'history_3_1', name: 'Causes of World War II'),
          Topic(id: 'history_3_2', name: 'Major Events'),
          Topic(id: 'history_3_3', name: 'Consequences'),
        ],
      ),

      Unit(
        id: 'social_history_4',
        name: 'History 4 - The World after World War II',
        description: 'History',
        topics: [
          Topic(id: 'history_4_1', name: 'Cold War'),
          Topic(id: 'history_4_2', name: 'United Nations'),
          Topic(id: 'history_4_3', name: 'Post War World'),
        ],
      ),

      Unit(
        id: 'social_history_5',
        name: 'History 5 - Social and Religious Reform Movements',
        description: 'History',
        topics: [
          Topic(id: 'history_5_1', name: 'Social Reform'),
          Topic(id: 'history_5_2', name: 'Religious Reform'),
          Topic(id: 'history_5_3', name: 'Reformers'),
        ],
      ),

      Unit(
        id: 'social_history_6',
        name: 'History 6 - Early Revolts against British Rule in Tamil Nadu',
        description: 'History',
        topics: [
          Topic(id: 'history_6_1', name: 'Early Revolts'),
          Topic(id: 'history_6_2', name: 'Tamil Nadu Resistance'),
          Topic(id: 'history_6_3', name: 'Freedom Fighters'),
        ],
      ),

      Unit(
        id: 'social_history_7',
        name: 'History 7 - Anti-Colonial Movements and Birth of Nationalism',
        description: 'History',
        topics: [
          Topic(id: 'history_7_1', name: 'Anti-Colonial Movement'),
          Topic(id: 'history_7_2', name: 'Nationalism'),
          Topic(id: 'history_7_3', name: 'Indian National Movement'),
        ],
      ),

      Unit(
        id: 'social_history_8',
        name: 'History 8 - Nationalism: Gandhian Phase',
        description: 'History',
        topics: [
          Topic(id: 'history_8_1', name: 'Gandhian Era'),
          Topic(id: 'history_8_2', name: 'Non-Cooperation Movement'),
          Topic(id: 'history_8_3', name: 'Civil Disobedience'),
        ],
      ),

      Unit(
        id: 'social_history_9',
        name: 'History 9 - Freedom Struggle in Tamil Nadu',
        description: 'History',
        topics: [
          Topic(id: 'history_9_1', name: 'Tamil Nadu Freedom Movement'),
          Topic(id: 'history_9_2', name: 'Important Leaders'),
          Topic(id: 'history_9_3', name: 'Major Events'),
        ],
      ),

      Unit(
        id: 'social_history_10',
        name: 'History 10 - Social Transformation in Tamil Nadu',
        description: 'History',
        topics: [
          Topic(id: 'history_10_1', name: 'Social Transformation'),
          Topic(id: 'history_10_2', name: 'Social Justice'),
          Topic(id: 'history_10_3', name: 'Tamil Nadu Society'),
        ],
      ),

      // GEOGRAPHY
      Unit(
        id: 'social_geo_1',
        name: 'Geography 1 - India: Location, Relief and Drainage',
        description: 'Geography',
        topics: [
          Topic(id: 'geo_1_1', name: 'Location of India'),
          Topic(id: 'geo_1_2', name: 'Relief Features'),
          Topic(id: 'geo_1_3', name: 'Drainage'),
        ],
      ),

      Unit(
        id: 'social_geo_2',
        name: 'Geography 2 - Climate and Natural Vegetation of India',
        description: 'Geography',
        topics: [
          Topic(id: 'geo_2_1', name: 'Indian Climate'),
          Topic(id: 'geo_2_2', name: 'Natural Vegetation'),
          Topic(id: 'geo_2_3', name: 'Climate Regions'),
        ],
      ),

      Unit(
        id: 'social_geo_3',
        name: 'Geography 3 - Components of Agriculture',
        description: 'Geography',
        topics: [
          Topic(id: 'geo_3_1', name: 'Agriculture'),
          Topic(id: 'geo_3_2', name: 'Crops'),
          Topic(id: 'geo_3_3', name: 'Agricultural Practices'),
        ],
      ),

      Unit(
        id: 'social_geo_4',
        name: 'Geography 4 - Resources and Industries',
        description: 'Geography',
        topics: [
          Topic(id: 'geo_4_1', name: 'Natural Resources'),
          Topic(id: 'geo_4_2', name: 'Industries'),
          Topic(id: 'geo_4_3', name: 'Industrial Development'),
        ],
      ),

      Unit(
        id: 'social_geo_5',
        name: 'Geography 5 - Population, Transport, Communication and Trade',
        description: 'Geography',
        topics: [
          Topic(id: 'geo_5_1', name: 'Population'),
          Topic(id: 'geo_5_2', name: 'Transport'),
          Topic(id: 'geo_5_3', name: 'Communication and Trade'),
        ],
      ),

      Unit(
        id: 'social_geo_6',
        name: 'Geography 6 - Physical Geography of Tamil Nadu',
        description: 'Geography',
        topics: [
          Topic(id: 'geo_6_1', name: 'Physical Features'),
          Topic(id: 'geo_6_2', name: 'Climate'),
          Topic(id: 'geo_6_3', name: 'Natural Resources'),
        ],
      ),

      Unit(
        id: 'social_geo_7',
        name: 'Geography 7 - Human Geography of Tamil Nadu',
        description: 'Geography',
        topics: [
          Topic(id: 'geo_7_1', name: 'Population'),
          Topic(id: 'geo_7_2', name: 'Urbanisation'),
          Topic(id: 'geo_7_3', name: 'Economic Activities'),
        ],
      ),

      // CIVICS
      Unit(
        id: 'social_civics_1',
        name: 'Civics 1 - Indian Constitution',
        description: 'Civics',
        topics: [
          Topic(id: 'civics_1_1', name: 'Constitution'),
          Topic(id: 'civics_1_2', name: 'Fundamental Rights'),
          Topic(id: 'civics_1_3', name: 'Fundamental Duties'),
        ],
      ),

      Unit(
        id: 'social_civics_2',
        name: 'Civics 2 - Central Government',
        description: 'Civics',
        topics: [
          Topic(id: 'civics_2_1', name: 'Union Government'),
          Topic(id: 'civics_2_2', name: 'Parliament'),
          Topic(id: 'civics_2_3', name: 'President and Prime Minister'),
        ],
      ),

      Unit(
        id: 'social_civics_3',
        name: 'Civics 3 - State Government',
        description: 'Civics',
        topics: [
          Topic(id: 'civics_3_1', name: 'State Government'),
          Topic(id: 'civics_3_2', name: 'Governor'),
          Topic(id: 'civics_3_3', name: 'Chief Minister'),
        ],
      ),

      Unit(
        id: 'social_civics_4',
        name: 'Civics 4 - India’s Foreign Policy',
        description: 'Civics',
        topics: [
          Topic(id: 'civics_4_1', name: 'Foreign Policy'),
          Topic(id: 'civics_4_2', name: 'International Relations'),
          Topic(id: 'civics_4_3', name: 'India and the World'),
        ],
      ),

      Unit(
        id: 'social_civics_5',
        name: 'Civics 5 - India’s International Relations',
        description: 'Civics',
        topics: [
          Topic(id: 'civics_5_1', name: 'International Organisations'),
          Topic(id: 'civics_5_2', name: 'India and Neighbours'),
          Topic(id: 'civics_5_3', name: 'Global Relations'),
        ],
      ),

      // ECONOMICS
      Unit(
        id: 'social_economics_1',
        name: 'Economics 1 - Gross Domestic Product and its Growth',
        description: 'Economics',
        topics: [
          Topic(id: 'economics_1_1', name: 'GDP'),
          Topic(id: 'economics_1_2', name: 'Economic Growth'),
          Topic(id: 'economics_1_3', name: 'National Income'),
        ],
      ),

      Unit(
        id: 'social_economics_2',
        name: 'Economics 2 - Globalization and Trade',
        description: 'Economics',
        topics: [
          Topic(id: 'economics_2_1', name: 'Globalization'),
          Topic(id: 'economics_2_2', name: 'International Trade'),
          Topic(id: 'economics_2_3', name: 'Trade Organisations'),
        ],
      ),

      Unit(
        id: 'social_economics_3',
        name: 'Economics 3 - Food Security and Nutrition',
        description: 'Economics',
        topics: [
          Topic(id: 'economics_3_1', name: 'Food Security'),
          Topic(id: 'economics_3_2', name: 'Nutrition'),
          Topic(id: 'economics_3_3', name: 'Public Distribution System'),
        ],
      ),

      Unit(
        id: 'social_economics_4',
        name: 'Economics 4 - Government and Taxes',
        description: 'Economics',
        topics: [
          Topic(id: 'economics_4_1', name: 'Government Revenue'),
          Topic(id: 'economics_4_2', name: 'Taxes'),
          Topic(id: 'economics_4_3', name: 'Public Expenditure'),
        ],
      ),

      Unit(
        id: 'social_economics_5',
        name: 'Economics 5 - Industrial Clusters in Tamil Nadu',
        description: 'Economics',
        topics: [
          Topic(id: 'economics_5_1', name: 'Industrial Clusters'),
          Topic(id: 'economics_5_2', name: 'Industries in Tamil Nadu'),
          Topic(id: 'economics_5_3', name: 'Industrial Development'),
        ],
      ),
    ],
  ),
];