import 'game_question.dart';

const List<GameQuestion> rapidFireQuestions = [
  // ============================================================
  // MATHEMATICS
  // ============================================================

  GameQuestion(
    id: 'math_001',
    subject: 'Mathematics',
    question: 'What is the value of 2 + 3 × 4?',
    options: [
      '20',
      '14',
      '24',
      '10',
    ],
    correctAnswerIndex: 1,
    explanation: 'Multiplication is done before addition. So 3 × 4 = 12, and 2 + 12 = 14.',
  ),

  GameQuestion(
    id: 'math_002',
    subject: 'Mathematics',
    question: 'What is the square of 12?',
    options: [
      '124',
      '144',
      '132',
      '122',
    ],
    correctAnswerIndex: 1,
    explanation: '12 × 12 = 144.',
  ),

  GameQuestion(
    id: 'math_003',
    subject: 'Mathematics',
    question: 'What is the value of √81?',
    options: [
      '7',
      '8',
      '9',
      '10',
    ],
    correctAnswerIndex: 2,
    explanation: '9 × 9 = 81, so √81 = 9.',
  ),

  GameQuestion(
    id: 'math_004',
    subject: 'Mathematics',
    question: 'What is the common difference of 3, 7, 11, 15?',
    options: [
      '2',
      '3',
      '4',
      '5',
    ],
    correctAnswerIndex: 2,
    explanation: 'Each term increases by 4.',
  ),

  GameQuestion(
    id: 'math_005',
    subject: 'Mathematics',
    question: 'What is the probability of getting a head when a fair coin is tossed once?',
    options: [
      '0',
      '1/4',
      '1/2',
      '1',
    ],
    correctAnswerIndex: 2,
    explanation: 'There are two equally likely outcomes: Head and Tail. Therefore probability of Head is 1/2.',
  ),

  // ============================================================
  // SCIENCE
  // ============================================================

  GameQuestion(
    id: 'science_001',
    subject: 'Science',
    question: 'What is the SI unit of force?',
    options: [
      'Joule',
      'Newton',
      'Watt',
      'Pascal',
    ],
    correctAnswerIndex: 1,
    explanation: 'The SI unit of force is Newton (N).',
  ),

  GameQuestion(
    id: 'science_002',
    subject: 'Science',
    question: 'Which organ pumps blood throughout the human body?',
    options: [
      'Lung',
      'Brain',
      'Heart',
      'Kidney',
    ],
    correctAnswerIndex: 2,
    explanation: 'The heart pumps blood throughout the body.',
  ),

  GameQuestion(
    id: 'science_003',
    subject: 'Science',
    question: 'What is the chemical symbol for oxygen?',
    options: [
      'Ox',
      'O',
      'C',
      'Og',
    ],
    correctAnswerIndex: 1,
    explanation: 'The chemical symbol for oxygen is O.',
  ),

  GameQuestion(
    id: 'science_004',
    subject: 'Science',
    question: 'Which gas is most abundant in Earth’s atmosphere?',
    options: [
      'Oxygen',
      'Carbon dioxide',
      'Nitrogen',
      'Hydrogen',
    ],
    correctAnswerIndex: 2,
    explanation: 'Nitrogen makes up the largest portion of Earth’s atmosphere.',
  ),

  GameQuestion(
    id: 'science_005',
    subject: 'Science',
    question: 'Which part of a plant mainly carries out photosynthesis?',
    options: [
      'Root',
      'Leaf',
      'Flower',
      'Fruit',
    ],
    correctAnswerIndex: 1,
    explanation: 'Leaves contain chlorophyll and are the main site of photosynthesis.',
  ),

  // ============================================================
  // SOCIAL SCIENCE
  // ============================================================

  GameQuestion(
    id: 'social_001',
    subject: 'Social Science',
    question: 'Which document is the supreme law of India?',
    options: [
      'Parliament Act',
      'Indian Constitution',
      'Election Act',
      'Civil Code',
    ],
    correctAnswerIndex: 1,
    explanation: 'The Constitution of India is the supreme law of the country.',
  ),

  GameQuestion(
    id: 'social_002',
    subject: 'Social Science',
    question: 'What is the capital of India?',
    options: [
      'Mumbai',
      'Kolkata',
      'New Delhi',
      'Chennai',
    ],
    correctAnswerIndex: 2,
    explanation: 'New Delhi is the capital of India.',
  ),

  GameQuestion(
    id: 'social_003',
    subject: 'Social Science',
    question: 'Which ocean lies to the south of India?',
    options: [
      'Atlantic Ocean',
      'Indian Ocean',
      'Pacific Ocean',
      'Arctic Ocean',
    ],
    correctAnswerIndex: 1,
    explanation: 'The Indian Ocean lies to the south of India.',
  ),

  GameQuestion(
    id: 'social_004',
    subject: 'Social Science',
    question: 'Which movement was led by Mahatma Gandhi in 1942?',
    options: [
      'Non-Cooperation Movement',
      'Quit India Movement',
      'Swadeshi Movement',
      'Civil Disobedience Movement',
    ],
    correctAnswerIndex: 1,
    explanation: 'The Quit India Movement was launched in 1942 under Mahatma Gandhi’s leadership.',
  ),

  GameQuestion(
    id: 'social_005',
    subject: 'Social Science',
    question: 'Which is the largest state of India by area?',
    options: [
      'Tamil Nadu',
      'Maharashtra',
      'Rajasthan',
      'Karnataka',
    ],
    correctAnswerIndex: 2,
    explanation: 'Rajasthan is the largest Indian state by geographical area.',
  ),

  // ============================================================
  // ENGLISH
  // ============================================================

  GameQuestion(
    id: 'english_001',
    subject: 'English',
    question: 'Choose the correct plural form of "child".',
    options: [
      'Childs',
      'Children',
      'Childes',
      'Childrens',
    ],
    correctAnswerIndex: 1,
    explanation: 'The correct plural form of child is children.',
  ),

  GameQuestion(
    id: 'english_002',
    subject: 'English',
    question: 'Choose the synonym of "happy".',
    options: [
      'Sad',
      'Angry',
      'Joyful',
      'Weak',
    ],
    correctAnswerIndex: 2,
    explanation: 'Joyful means happy.',
  ),

  GameQuestion(
    id: 'english_003',
    subject: 'English',
    question: 'Which word is a noun?',
    options: [
      'Quickly',
      'Beautiful',
      'Teacher',
      'Run',
    ],
    correctAnswerIndex: 2,
    explanation: 'Teacher is a noun because it names a person.',
  ),

  GameQuestion(
    id: 'english_004',
    subject: 'English',
    question: 'Choose the correct past tense of "go".',
    options: [
      'Goed',
      'Gone',
      'Went',
      'Going',
    ],
    correctAnswerIndex: 2,
    explanation: 'The simple past tense of go is went.',
  ),

  GameQuestion(
    id: 'english_005',
    subject: 'English',
    question: 'What is the opposite of "ancient"?',
    options: [
      'Old',
      'Modern',
      'Historic',
      'Past',
    ],
    correctAnswerIndex: 1,
    explanation: 'Modern is the opposite of ancient.',
  ),

  // ============================================================
  // TAMIL
  // ============================================================

  GameQuestion(
    id: 'tamil_001',
    subject: 'Tamil',
    question: 'தமிழ் மொழியின் முதல் எழுத்து எது?',
    options: [
      'அ',
      'ஆ',
      'இ',
      'ஈ',
    ],
    correctAnswerIndex: 0,
    explanation: 'தமிழ் உயிரெழுத்துகளில் முதல் எழுத்து "அ".',
  ),

  GameQuestion(
    id: 'tamil_002',
    subject: 'Tamil',
    question: 'தமிழில் உயிரெழுத்துகள் எத்தனை?',
    options: [
      '10',
      '12',
      '18',
      '216',
    ],
    correctAnswerIndex: 1,
    explanation: 'தமிழில் 12 உயிரெழுத்துகள் உள்ளன.',
  ),

  GameQuestion(
    id: 'tamil_003',
    subject: 'Tamil',
    question: 'தமிழில் மெய்யெழுத்துகள் எத்தனை?',
    options: [
      '12',
      '18',
      '216',
      '247',
    ],
    correctAnswerIndex: 1,
    explanation: 'தமிழில் 18 மெய்யெழுத்துகள் உள்ளன.',
  ),

  GameQuestion(
    id: 'tamil_004',
    subject: 'Tamil',
    question: 'தமிழ் எழுத்துக்கள் மொத்தம் எத்தனை?',
    options: [
      '216',
      '247',
      '30',
      '12',
    ],
    correctAnswerIndex: 1,
    explanation: 'தமிழ் எழுத்துக்கள் மொத்தம் 247.',
  ),

  GameQuestion(
    id: 'tamil_005',
    subject: 'Tamil',
    question: 'திருக்குறளை இயற்றியவர் யார்?',
    options: [
      'கம்பர்',
      'திருவள்ளுவர்',
      'அவ்வையார்',
      'இளங்கோவடிகள்',
    ],
    correctAnswerIndex: 1,
    explanation: 'திருக்குறளை இயற்றியவர் திருவள்ளுவர்.',
  ),
];

List<GameQuestion> questionsForSubject(String subject) {
  return rapidFireQuestions
      .where(
        (question) =>
            question.subject.toLowerCase() == subject.toLowerCase(),
      )
      .toList();
}