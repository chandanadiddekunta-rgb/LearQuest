import 'curriculum_data.dart';
import 'topic_content_data.dart';

/// LearnQuest - Class 10 Tamil Nadu State Board
/// English and Social Science topic content.
///
/// Uses the actual topic IDs and names from curriculum_data.dart.
/// Does not modify Science or Mathematics content.

String _englishCategory(String topicName) {
  final name = topicName.toLowerCase();

  if (name.contains('prose')) return 'prose';
  if (name.contains('poem')) return 'poetry';
  if (name.contains('supplementary')) return 'supplementary';
  if (name.contains('grammar')) return 'grammar';
  if (name.contains('writing')) return 'writing';
  if (name.contains('listening') || name.contains('speaking')) {
    return 'communication';
  }

  return 'general';
}

String _socialCategory(String unitName) {
  final name = unitName.toLowerCase();

  if (name.contains('history')) return 'history';
  if (name.contains('geography')) return 'geography';
  if (name.contains('civics')) return 'civics';
  if (name.contains('economics')) return 'economics';

  return 'social science';
}

TopicContent _buildEnglishContent({
  required String id,
  required String unitName,
  required String topicName,
}) {
  final category = _englishCategory(topicName);

  late String objective;
  late String explanation;
  late List<ContentPoint> concepts;
  late List<DefinitionItem> definitions;
  late List<String> terms;
  late List<String> applications;
  late List<String> oneMark;
  late List<String> twoMark;
  late List<String> threeMark;
  late List<String> fiveMark;
  late List<WorkedExample> examples;
  late List<String> revision;

  switch (category) {
    case 'prose':
      objective =
          'Understand the prose lesson "$topicName", its central idea, '
          'characters, events, vocabulary and message.';

      explanation =
          'Read the prose lesson carefully and identify its central idea. '
          'Observe the important characters, events and the way the author '
          'develops the theme. Learn the meanings of unfamiliar words and '
          'understand how each paragraph contributes to the lesson. '
          'Practise summarising the lesson and answering questions in '
          'clear, grammatically correct English.';

      concepts = const [
        ContentPoint(
          title: 'Central idea',
          description: 'The main thought or message developed throughout the prose lesson.',
        ),
        ContentPoint(
          title: 'Characters',
          description: 'The people or figures involved in the events of the lesson.',
        ),
        ContentPoint(
          title: 'Sequence of events',
          description: 'The order in which the important events take place.',
        ),
        ContentPoint(
          title: 'Vocabulary',
          description: 'The meanings and appropriate uses of important words.',
        ),
        ContentPoint(
          title: 'Author’s message',
          description: 'The idea or value communicated through the lesson.',
        ),
      ];

      definitions = const [
        DefinitionItem(
          term: 'Prose',
          definition: 'Written or spoken language arranged in ordinary sentences and paragraphs.',
        ),
        DefinitionItem(
          term: 'Theme',
          definition: 'The central subject or idea of a literary work.',
        ),
        DefinitionItem(
          term: 'Summary',
          definition: 'A short account containing the most important points of a text.',
        ),
        DefinitionItem(
          term: 'Vocabulary',
          definition: 'The words known and used by a person or within a language.',
        ),
      ];

      terms = const [
        'Prose',
        'Theme',
        'Central idea',
        'Character',
        'Vocabulary',
        'Summary',
      ];

      applications = const [
        'Summarise a prose lesson in your own words.',
        'Describe the important characters and their actions.',
        'Use newly learned vocabulary in original sentences.',
        'Connect the lesson message with everyday situations.',
      ];

      oneMark = [
        'What is the title of the prose lesson "$topicName"?',
        'What is the central idea of the lesson?',
        'Name an important character in the lesson.',
        'What is meant by prose?',
        'Mention one message conveyed by the lesson.',
      ];

      twoMark = [
        'Write two sentences about the central idea of "$topicName".',
        'Describe an important character from the lesson.',
        'Mention two important events in the lesson.',
        'Write the meaning of two important words from the lesson.',
      ];

      threeMark = [
        'Write a short summary of "$topicName".',
        'Explain the important events in the prose lesson.',
        'Describe the message conveyed by the author.',
      ];

      fiveMark = [
        'Write a detailed summary of "$topicName".',
        'Explain the central idea and important characters of the lesson.',
        'Discuss the message of the prose lesson with suitable details.',
      ];

      examples = const [
        WorkedExample(
          question: 'How should you write a prose lesson summary?',
          steps: [
            'Read the complete lesson.',
            'Identify the central idea and important events.',
            'Select the details necessary to understand the lesson.',
            'Arrange the selected points in the correct order.',
            'Write the summary in your own words.',
          ],
          answer:
              'A good summary presents the central idea and essential events clearly, without unnecessary details.',
        ),
      ];

      revision = const [
        'Read the lesson and understand its central idea.',
        'Remember the important characters and events.',
        'Learn the meanings of new words.',
        'Practise writing a short summary.',
        'Review the lesson questions.',
      ];
      break;

    case 'poetry':
      objective =
          'Understand the poem "$topicName", its theme, speaker, imagery, '
          'poetic language and message.';

      explanation =
          'Read the poem more than once. Identify its speaker, theme and '
          'sequence of ideas. Pay attention to the poet’s choice of words, '
          'imagery, sound patterns and figures of speech. Understand the '
          'meaning of each stanza and explain the poem’s message in your '
          'own words.';

      concepts = const [
        ContentPoint(
          title: 'Theme',
          description: 'The main idea or feeling expressed by the poem.',
        ),
        ContentPoint(
          title: 'Speaker',
          description: 'The voice that expresses the thoughts in the poem.',
        ),
        ContentPoint(
          title: 'Imagery',
          description: 'Descriptive language that creates pictures or sensations in the reader’s mind.',
        ),
        ContentPoint(
          title: 'Figures of speech',
          description: 'Creative expressions used to make poetic language meaningful and effective.',
        ),
        ContentPoint(
          title: 'Stanza',
          description: 'A group of lines forming a section of a poem.',
        ),
      ];

      definitions = const [
        DefinitionItem(
          term: 'Poetry',
          definition: 'A literary form that uses carefully chosen language, rhythm and expression.',
        ),
        DefinitionItem(
          term: 'Stanza',
          definition: 'A group of lines forming a unit in a poem.',
        ),
        DefinitionItem(
          term: 'Imagery',
          definition: 'Language that appeals to the senses and creates mental pictures.',
        ),
        DefinitionItem(
          term: 'Rhyme',
          definition: 'Similarity of sounds, especially at the ends of lines.',
        ),
        DefinitionItem(
          term: 'Metaphor',
          definition: 'A figure of speech that describes one thing as another to suggest a comparison.',
        ),
      ];

      terms = const [
        'Poetry',
        'Stanza',
        'Theme',
        'Imagery',
        'Rhyme',
        'Metaphor',
        'Speaker',
      ];

      applications = const [
        'Explain the meaning of a stanza in your own words.',
        'Identify images and figures of speech.',
        'Describe the emotions expressed in a poem.',
        'Use suitable poetic expressions in creative writing.',
      ];

      oneMark = [
        'Who is the poet of "$topicName"?',
        'What is the central theme of the poem?',
        'What is a stanza?',
        'Define imagery.',
        'Mention one poetic device.',
      ];

      twoMark = [
        'Explain the central idea of the poem.',
        'Describe the meaning of any one stanza.',
        'Identify and explain a poetic device from the poem.',
        'What feelings are expressed in the poem?',
      ];

      threeMark = [
        'Write a short appreciation of the poem.',
        'Explain the important ideas expressed by the poet.',
        'Describe the imagery and message of the poem.',
      ];

      fiveMark = [
        'Write a detailed appreciation of "$topicName".',
        'Explain the theme, imagery and message of the poem.',
        'Describe the poem stanza by stanza in your own words.',
      ];

      examples = const [
        WorkedExample(
          question: 'How do you appreciate a poem?',
          steps: [
            'Mention the title and poet.',
            'Identify the central theme.',
            'Explain the important ideas.',
            'Discuss imagery and poetic devices.',
            'Conclude with the message of the poem.',
          ],
          answer:
              'A poem appreciation explains its theme, language, poetic devices and message in a clear and organised manner.',
        ),
      ];

      revision = const [
        'Remember the poem title and poet.',
        'Understand the meaning of each stanza.',
        'Identify the theme and speaker.',
        'Revise imagery and figures of speech.',
        'Practise poem appreciation.',
      ];
      break;

    case 'supplementary':
      objective =
          'Understand the supplementary lesson "$topicName", its plot, '
          'characters, events and message.';

      explanation =
          'Study the supplementary lesson by following the sequence of '
          'events. Identify the main characters, their actions and the '
          'important turning points. Understand the conflict and its '
          'resolution, where applicable. Learn how the ending connects '
          'with the central message of the story.';

      concepts = const [
        ContentPoint(
          title: 'Plot',
          description: 'The sequence of events that forms the story.',
        ),
        ContentPoint(
          title: 'Characters',
          description: 'The people or figures who take part in the story.',
        ),
        ContentPoint(
          title: 'Setting',
          description: 'The time and place in which the story happens.',
        ),
        ContentPoint(
          title: 'Conflict',
          description: 'A problem or struggle that influences the events of a story.',
        ),
        ContentPoint(
          title: 'Moral or message',
          description: 'The lesson or idea that the reader can take from the story.',
        ),
      ];

      definitions = const [
        DefinitionItem(
          term: 'Plot',
          definition: 'The connected sequence of events in a story.',
        ),
        DefinitionItem(
          term: 'Character',
          definition: 'A person or figure represented in a literary work.',
        ),
        DefinitionItem(
          term: 'Setting',
          definition: 'The time and place in which a story takes place.',
        ),
        DefinitionItem(
          term: 'Conflict',
          definition: 'A struggle or problem that drives the story forward.',
        ),
      ];

      terms = const [
        'Plot',
        'Character',
        'Setting',
        'Conflict',
        'Narration',
        'Message',
      ];

      applications = const [
        'Retell the story in the correct order.',
        'Describe the characters using evidence from the lesson.',
        'Explain the main problem and its resolution.',
        'Discuss the message of the story.',
      ];

      oneMark = [
        'Who is the author of "$topicName"?',
        'Name the main character of the story.',
        'What is the setting of the story?',
        'What is meant by plot?',
        'Mention one important event in the story.',
      ];

      twoMark = [
        'Describe the main character briefly.',
        'Mention two important events in the story.',
        'Explain the main problem in the story.',
        'Write the message conveyed by the story.',
      ];

      threeMark = [
        'Write a short summary of "$topicName".',
        'Explain the important characters and events.',
        'Describe how the story develops towards its ending.',
      ];

      fiveMark = [
        'Write a detailed summary of the supplementary lesson.',
        'Describe the characters and the important events in the story.',
        'Explain the message of the story with suitable details.',
      ];

      examples = const [
        WorkedExample(
          question: 'How can you prepare a story summary?',
          steps: [
            'Identify the setting and main characters.',
            'Understand the beginning of the story.',
            'Arrange the major events in order.',
            'Explain the main problem and its resolution.',
            'Mention the message of the story.',
          ],
          answer:
              'A story summary includes the setting, main characters, major events and central message.',
        ),
      ];

      revision = const [
        'Remember the author and title.',
        'Identify the main characters.',
        'Revise the sequence of events.',
        'Understand the ending and message.',
        'Practise writing the story summary.',
      ];
      break;

    case 'grammar':
      objective =
          'Improve grammatical accuracy by understanding sentence structure, '
          'parts of speech, tense, agreement and language rules.';

      explanation =
          'Grammar provides rules for forming meaningful and correct '
          'sentences. Learn the functions of nouns, pronouns, verbs, '
          'adjectives, adverbs, prepositions and conjunctions. Practise '
          'tense forms, subject-verb agreement, articles, question tags '
          'and sentence transformation using examples.';

      concepts = const [
        ContentPoint(
          title: 'Parts of speech',
          description: 'Words are classified according to their functions in a sentence.',
        ),
        ContentPoint(
          title: 'Tenses',
          description: 'Verb forms indicate the time of an action or state.',
        ),
        ContentPoint(
          title: 'Subject-verb agreement',
          description: 'The verb must agree with its subject in number and person.',
        ),
        ContentPoint(
          title: 'Sentence structure',
          description: 'Words and phrases are arranged to express a complete idea.',
        ),
        ContentPoint(
          title: 'Punctuation',
          description: 'Punctuation marks organise written language and clarify meaning.',
        ),
      ];

      definitions = const [
        DefinitionItem(
          term: 'Noun',
          definition: 'A word that names a person, place, thing or idea.',
        ),
        DefinitionItem(
          term: 'Pronoun',
          definition: 'A word used in place of a noun.',
        ),
        DefinitionItem(
          term: 'Verb',
          definition: 'A word that expresses an action or state.',
        ),
        DefinitionItem(
          term: 'Adjective',
          definition: 'A word that describes a noun or pronoun.',
        ),
        DefinitionItem(
          term: 'Adverb',
          definition: 'A word that modifies a verb, adjective or another adverb.',
        ),
        DefinitionItem(
          term: 'Preposition',
          definition: 'A word that shows a relationship between a noun or pronoun and another word.',
        ),
      ];

      terms = const [
        'Noun',
        'Pronoun',
        'Verb',
        'Adjective',
        'Adverb',
        'Preposition',
        'Conjunction',
        'Tense',
      ];

      applications = const [
        'Write grammatically correct sentences.',
        'Correct errors in sentences.',
        'Use suitable tense forms in writing.',
        'Improve clarity in spoken and written English.',
      ];

      oneMark = const [
        'Define a noun.',
        'What is a pronoun?',
        'Identify the verb in: "She sings well."',
        'What is an adjective?',
        'What is subject-verb agreement?',
      ];

      twoMark = const [
        'Differentiate between a noun and a pronoun.',
        'Explain the three main time references used in English tenses.',
        'Correct two sentences containing grammatical errors.',
        'Write two examples of adjectives.',
      ];

      threeMark = const [
        'Explain the parts of speech with examples.',
        'Describe subject-verb agreement with examples.',
        'Explain the use of different tense forms.',
      ];

      fiveMark = const [
        'Explain the major parts of speech with suitable examples.',
        'Describe tense forms and their uses with examples.',
        'Explain important sentence correction rules with examples.',
      ];

      examples = const [
        WorkedExample(
          question: 'Identify the parts of speech in: "The clever girl writes neatly."',
          steps: [
            '"The" is an article.',
            '"clever" describes the girl.',
            '"girl" names a person.',
            '"writes" expresses an action.',
            '"neatly" describes how she writes.',
          ],
          answer:
              'The: article; clever: adjective; girl: noun; writes: verb; neatly: adverb.',
        ),
        WorkedExample(
          question: 'Choose the correct verb: "She ___ to school every day."',
          steps: [
            'Identify the subject: She.',
            'The sentence describes a regular habit.',
            'Use the simple present form that agrees with a singular third-person subject.',
          ],
          answer: 'She goes to school every day.',
        ),
      ];

      revision = const [
        'Revise the parts of speech.',
        'Practise present, past and future tenses.',
        'Check subject-verb agreement.',
        'Revise articles and prepositions.',
        'Practise sentence correction.',
      ];
      break;

    case 'writing':
      objective =
          'Develop clear and organised written communication using correct '
          'format, grammar, vocabulary and paragraph structure.';

      explanation =
          'Good writing communicates ideas clearly. Understand the purpose '
          'and audience before writing. Organise the content into an '
          'introduction, body and conclusion. Use suitable vocabulary, '
          'correct grammar, linking words and appropriate punctuation. '
          'Follow the required format for letters, reports, notices, '
          'paragraphs and other writing tasks.';

      concepts = const [
        ContentPoint(
          title: 'Purpose and audience',
          description: 'Understand why you are writing and who will read it.',
        ),
        ContentPoint(
          title: 'Organisation',
          description: 'Arrange ideas in a logical order.',
        ),
        ContentPoint(
          title: 'Paragraph structure',
          description: 'Develop one connected idea in each paragraph.',
        ),
        ContentPoint(
          title: 'Formal language',
          description: 'Use polite and appropriate language in formal communication.',
        ),
        ContentPoint(
          title: 'Proofreading',
          description: 'Check grammar, spelling, punctuation and format before submitting.',
        ),
      ];

      definitions = const [
        DefinitionItem(
          term: 'Paragraph',
          definition: 'A group of related sentences developing one main idea.',
        ),
        DefinitionItem(
          term: 'Formal letter',
          definition: 'A letter written for official or professional communication.',
        ),
        DefinitionItem(
          term: 'Proofreading',
          definition: 'Checking a written text to correct errors before finalising it.',
        ),
        DefinitionItem(
          term: 'Draft',
          definition: 'An early version of a piece of writing.',
        ),
      ];

      terms = const [
        'Paragraph',
        'Introduction',
        'Conclusion',
        'Formal letter',
        'Informal letter',
        'Draft',
        'Proofreading',
      ];

      applications = const [
        'Write letters for formal and informal purposes.',
        'Prepare reports and notices.',
        'Write paragraphs on familiar topics.',
        'Organise ideas into connected paragraphs.',
      ];

      oneMark = const [
        'What is a paragraph?',
        'What is proofreading?',
        'Mention one feature of a formal letter.',
        'Why is a conclusion important?',
        'What is a draft?',
      ];

      twoMark = const [
        'Mention two differences between formal and informal letters.',
        'Write two features of a good paragraph.',
        'Why should a writer proofread a draft?',
        'What are the parts of an organised composition?',
      ];

      threeMark = const [
        'Explain the structure of a formal letter.',
        'Describe the features of effective paragraph writing.',
        'Explain the importance of planning before writing.',
      ];

      fiveMark = const [
        'Write a well-organised paragraph on a familiar social topic.',
        'Prepare a formal letter using the correct format.',
        'Explain the stages involved in effective writing.',
      ];

      examples = const [
        WorkedExample(
          question: 'How do you write a well-organised paragraph?',
          steps: [
            'Introduce the main idea in the first sentence.',
            'Add supporting details and examples.',
            'Arrange the sentences logically.',
            'Use linking words where necessary.',
            'End with a suitable concluding sentence.',
          ],
          answer:
              'A good paragraph has one central idea, supporting details and a clear concluding sentence.',
        ),
      ];

      revision = const [
        'Understand the purpose of the writing task.',
        'Follow the correct format.',
        'Organise ideas logically.',
        'Use correct grammar and punctuation.',
        'Proofread before submitting.',
      ];
      break;

    case 'communication':
      objective =
          'Improve listening comprehension, spoken fluency, pronunciation '
          'and the ability to communicate confidently in English.';

      explanation =
          'Effective communication requires careful listening and clear '
          'speaking. Listen for the main idea and supporting details. '
          'Respond appropriately, pronounce words clearly and organise '
          'spoken ideas. Use suitable expressions in conversations, '
          'discussions and presentations.';

      concepts = const [
        ContentPoint(
          title: 'Active listening',
          description: 'Pay attention to the speaker and identify important information.',
        ),
        ContentPoint(
          title: 'Pronunciation',
          description: 'Produce speech sounds clearly and appropriately.',
        ),
        ContentPoint(
          title: 'Fluency',
          description: 'Express ideas smoothly without unnecessary pauses.',
        ),
        ContentPoint(
          title: 'Conversation',
          description: 'Exchange information through meaningful spoken interaction.',
        ),
        ContentPoint(
          title: 'Response',
          description: 'Give relevant and understandable answers to spoken questions.',
        ),
      ];

      definitions = const [
        DefinitionItem(
          term: 'Listening',
          definition: 'The process of receiving and understanding spoken language.',
        ),
        DefinitionItem(
          term: 'Speaking',
          definition: 'Expressing ideas and information orally.',
        ),
        DefinitionItem(
          term: 'Pronunciation',
          definition: 'The way in which words and sounds are spoken.',
        ),
        DefinitionItem(
          term: 'Fluency',
          definition: 'The ability to communicate smoothly and naturally.',
        ),
      ];

      terms = const [
        'Listening',
        'Speaking',
        'Pronunciation',
        'Fluency',
        'Conversation',
        'Response',
      ];

      applications = const [
        'Participate in classroom conversations.',
        'Listen to instructions and identify key points.',
        'Give short oral presentations.',
        'Ask and answer questions politely.',
      ];

      oneMark = const [
        'What is active listening?',
        'Define pronunciation.',
        'What is fluency?',
        'Mention one quality of a good speaker.',
        'Why is listening important?',
      ];

      twoMark = const [
        'Mention two ways to improve listening skills.',
        'Write two qualities of effective speaking.',
        'Why is pronunciation important in communication?',
        'How can you respond politely during a conversation?',
      ];

      threeMark = const [
        'Explain the importance of listening and speaking skills.',
        'Describe the qualities of effective oral communication.',
        'Explain how to participate in a group discussion.',
      ];

      fiveMark = const [
        'Describe the methods used to improve English communication skills.',
        'Explain the importance of listening and speaking in everyday life.',
        'Prepare a short speech on a familiar topic.',
      ];

      examples = const [
        WorkedExample(
          question: 'How should you respond during a conversation?',
          steps: [
            'Listen carefully to the speaker.',
            'Understand the question or statement.',
            'Think of a relevant response.',
            'Speak clearly and politely.',
          ],
          answer:
              'A good response is relevant, clear, polite and connected to what the speaker has said.',
        ),
      ];

      revision = const [
        'Listen carefully before responding.',
        'Practise pronunciation regularly.',
        'Speak in complete sentences.',
        'Use polite expressions.',
        'Practise short conversations and presentations.',
      ];
      break;

    default:
      objective =
          'Develop reading comprehension, vocabulary, grammar and '
          'communication skills through the English lesson.';

      explanation =
          'Read the topic carefully, identify its purpose and understand '
          'the important ideas. Learn new vocabulary, review sentence '
          'structures and practise expressing the main points in your '
          'own words.';

      concepts = const [
        ContentPoint(
          title: 'Comprehension',
          description: 'Understand the meaning and important ideas in a text.',
        ),
        ContentPoint(
          title: 'Vocabulary',
          description: 'Learn and use words accurately.',
        ),
        ContentPoint(
          title: 'Expression',
          description: 'Communicate ideas clearly.',
        ),
      ];

      definitions = const [
        DefinitionItem(
          term: 'Comprehension',
          definition: 'The ability to understand a text or spoken message.',
        ),
        DefinitionItem(
          term: 'Vocabulary',
          definition: 'The words known and used by a person.',
        ),
      ];

      terms = const ['Comprehension', 'Vocabulary', 'Expression'];

      applications = const [
        'Read carefully and identify key information.',
        'Explain ideas in your own words.',
        'Use new vocabulary in sentences.',
      ];

      oneMark = const [
        'What is the main idea of the topic?',
        'Define vocabulary.',
        'What is comprehension?',
      ];

      twoMark = const [
        'Explain two important ideas from the topic.',
        'Write two new words and their meanings.',
      ];

      threeMark = const [
        'Summarise the topic in your own words.',
        'Explain the important ideas from the topic.',
      ];

      fiveMark = const [
        'Write a detailed explanation of the topic.',
        'Discuss the important ideas and their significance.',
      ];

      examples = const [
        WorkedExample(
          question: 'How can you understand a reading passage?',
          steps: [
            'Read the passage once for its general meaning.',
            'Read again and identify important details.',
            'Understand unfamiliar words from context.',
            'Answer questions using information from the passage.',
          ],
          answer:
              'Reading for the main idea and then checking supporting details helps improve comprehension.',
        ),
      ];

      revision = const [
        'Understand the main idea.',
        'Learn important vocabulary.',
        'Review the key concepts.',
        'Practise answering questions.',
      ];
  }

  return TopicContent(
    topicId: id,
    subject: 'English',
    unit: unitName,
    topic: topicName,
    objective: objective,
    explanation: explanation,
    keyConcepts: concepts,
    definitions: definitions,
    formulas: const [],
    steps: [
      StepItem(
        number: 1,
        title: 'Introduction',
        description: 'Understand the purpose of $topicName.',
      ),
      StepItem(
        number: 2,
        title: 'Read and understand',
        description: 'Study the topic carefully and identify its main ideas.',
      ),
      StepItem(
        number: 3,
        title: 'Learn key terms',
        description: 'Understand the important vocabulary and definitions.',
      ),
      StepItem(
        number: 4,
        title: 'Practise',
        description: 'Complete the examples and practise using the concepts.',
      ),
      StepItem(
        number: 5,
        title: 'Exam preparation',
        description: 'Practise questions according to the marks allotted.',
      ),
      StepItem(
        number: 6,
        title: 'Revision',
        description: 'Review the main ideas and important terms.',
      ),
    ],
    workedExamples: examples,
    applications: applications,
    commonMistakes: const [
      'Do not write answers without understanding the question.',
      'Check spelling and punctuation.',
      'Use correct grammar and sentence structure.',
      'Support answers with relevant details from the lesson.',
      'Follow the required format in writing tasks.',
      'Keep answers clear and relevant to the marks allotted.',
    ],
    importantTerms: terms,
    examQuestions: ExamQuestionGroup(
      oneMark: oneMark,
      twoMark: twoMark,
      threeMark: threeMark,
      fiveMark: fiveMark,
    ),
    quickRevision: revision,
  );
}

TopicContent _buildSocialScienceContent({
  required String id,
  required String unitName,
  required String topicName,
}) {
  final category = _socialCategory(unitName);

  late String objective;
  late String explanation;
  late List<ContentPoint> concepts;
  late List<DefinitionItem> definitions;
  late List<String> terms;
  late List<String> applications;
  late List<String> oneMark;
  late List<String> twoMark;
  late List<String> threeMark;
  late List<String> fiveMark;
  late List<WorkedExample> examples;
  late List<String> revision;

  switch (category) {
    case 'history':
      objective =
          'Understand "$topicName" in its historical context, including '
          'background, causes, important developments, events and effects.';

      explanation =
          'Study the historical background of $topicName. Identify the '
          'important people, places, organisations and events connected '
          'with the topic. Arrange events in chronological order and '
          'understand their causes and consequences. Distinguish between '
          'immediate and long-term effects wherever relevant.';

      concepts = const [
        ContentPoint(
          title: 'Historical background',
          description: 'The conditions and developments that existed before an event.',
        ),
        ContentPoint(
          title: 'Causes',
          description: 'The factors that contributed to a historical event.',
        ),
        ContentPoint(
          title: 'Important events',
          description: 'The major developments associated with the topic.',
        ),
        ContentPoint(
          title: 'Historical personalities',
          description: 'People whose actions or ideas influenced events.',
        ),
        ContentPoint(
          title: 'Consequences',
          description: 'The changes and effects that followed an event.',
        ),
      ];

      definitions = const [
        DefinitionItem(
          term: 'History',
          definition: 'The study of past events and human societies.',
        ),
        DefinitionItem(
          term: 'Chronology',
          definition: 'The arrangement of events in the order in which they occurred.',
        ),
        DefinitionItem(
          term: 'Cause',
          definition: 'A factor that produces or contributes to an event.',
        ),
        DefinitionItem(
          term: 'Consequence',
          definition: 'A result or effect of an action or event.',
        ),
      ];

      terms = const [
        'Historical background',
        'Chronology',
        'Cause',
        'Event',
        'Consequence',
        'Historical source',
      ];

      applications = const [
        'Prepare timelines of historical events.',
        'Compare causes and consequences.',
        'Understand how past events influenced later developments.',
        'Use historical evidence to support explanations.',
      ];

      oneMark = [
        'What is meant by $topicName?',
        'Mention one important event connected with $topicName.',
        'Name one important personality associated with the topic.',
        'What is chronology?',
        'Mention one consequence related to the topic.',
      ];

      twoMark = [
        'Write two important features of $topicName.',
        'Mention two factors connected with the topic.',
        'Explain the historical importance of the topic briefly.',
        'Write two consequences or developments related to the topic.',
      ];

      threeMark = [
        'Explain the important causes and developments related to $topicName.',
        'Describe the role of important personalities connected with the topic.',
        'Explain the historical significance of the topic.',
      ];

      fiveMark = [
        'Explain $topicName in detail with its historical background and significance.',
        'Discuss the major events and their consequences.',
        'Write a detailed account of the causes, developments and effects related to the topic.',
      ];

      examples = const [
        WorkedExample(
          question: 'How should you explain a historical event?',
          steps: [
            'Introduce the historical background.',
            'Identify the causes.',
            'Describe the major events in chronological order.',
            'Mention the important people involved.',
            'Explain the consequences and significance.',
          ],
          answer:
              'A complete historical explanation connects the background, causes, events and consequences using accurate details.',
        ),
      ];

      revision = const [
        'Remember the historical background.',
        'Revise important dates and events from the lesson.',
        'Identify important personalities.',
        'Understand causes and consequences.',
        'Practise chronological explanations.',
      ];
      break;

    case 'geography':
      objective =
          'Understand "$topicName" through its location, physical features, '
          'natural processes, resources and relationship with human activities.';

      explanation =
          'Geography studies places, environments and the relationships '
          'between people and their surroundings. While studying $topicName, '
          'identify its location, major features and distribution. Understand '
          'the natural or human processes involved and use maps, diagrams '
          'and examples where appropriate.';

      concepts = const [
        ContentPoint(
          title: 'Location',
          description: 'Identify where the geographical feature or region is situated.',
        ),
        ContentPoint(
          title: 'Physical features',
          description: 'Understand landforms and other natural characteristics.',
        ),
        ContentPoint(
          title: 'Climate and environment',
          description: 'Study environmental conditions and natural processes where relevant.',
        ),
        ContentPoint(
          title: 'Resources',
          description: 'Understand the distribution and use of natural resources.',
        ),
        ContentPoint(
          title: 'Human activities',
          description: 'Study how people use and influence geographical environments.',
        ),
      ];

      definitions = const [
        DefinitionItem(
          term: 'Geography',
          definition: 'The study of Earth, its places, environments and human interactions.',
        ),
        DefinitionItem(
          term: 'Climate',
          definition: 'The long-term pattern of weather conditions in a region.',
        ),
        DefinitionItem(
          term: 'Natural resource',
          definition: 'A material or feature obtained from nature and useful to people.',
        ),
        DefinitionItem(
          term: 'Map',
          definition: 'A representation of the whole or part of Earth’s surface.',
        ),
      ];

      terms = const [
        'Location',
        'Physical features',
        'Climate',
        'Natural resources',
        'Distribution',
        'Environment',
        'Map',
      ];

      applications = const [
        'Locate important places using maps.',
        'Interpret geographical diagrams and symbols.',
        'Explain relationships between environment and human activities.',
        'Understand resource use and conservation.',
      ];

      oneMark = [
        'Define $topicName.',
        'What is meant by geographical distribution?',
        'Mention one important feature related to the topic.',
        'What is a map?',
        'Define a natural resource.',
      ];

      twoMark = [
        'Write two important features of $topicName.',
        'Explain the importance of studying this geographical topic.',
        'Mention two ways in which people interact with the environment.',
        'Write two points about the distribution of the feature.',
      ];

      threeMark = [
        'Explain the major features of $topicName.',
        'Describe the relationship between the topic and human activities.',
        'Explain the importance of the geographical feature.',
      ];

      fiveMark = [
        'Explain $topicName with suitable geographical examples.',
        'Describe the important features and their significance.',
        'Discuss the relationship between geographical conditions and human activities.',
      ];

      examples = const [
        WorkedExample(
          question: 'How should you study a geographical feature?',
          steps: [
            'Identify its location.',
            'Describe its major physical characteristics.',
            'Understand the natural processes involved.',
            'Study its importance to people and the environment.',
            'Use a map or diagram if required.',
          ],
          answer:
              'A geographical explanation should include location, characteristics, processes and significance.',
        ),
      ];

      revision = const [
        'Locate the relevant region on a map.',
        'Revise important physical features.',
        'Understand geographical terms.',
        'Study the relationship with human activities.',
        'Practise map-based questions where relevant.',
      ];
      break;

    case 'civics':
      objective =
          'Understand "$topicName" in the context of the Indian political '
          'system, constitutional principles, institutions and citizenship.';

      explanation =
          'Civics explains the organisation and functioning of government '
          'and the rights and responsibilities of citizens. Study the '
          'meaning and purpose of $topicName, the institutions or principles '
          'involved and their role in democratic administration. Understand '
          'how constitutional rules and public institutions affect citizens.';

      concepts = const [
        ContentPoint(
          title: 'Constitutional framework',
          description: 'The basic rules and principles that guide government.',
        ),
        ContentPoint(
          title: 'Government institutions',
          description: 'The bodies responsible for making, implementing and interpreting laws.',
        ),
        ContentPoint(
          title: 'Democracy',
          description: 'A system in which people participate in choosing and influencing government.',
        ),
        ContentPoint(
          title: 'Rights and duties',
          description: 'The freedoms and responsibilities associated with citizenship.',
        ),
        ContentPoint(
          title: 'Public administration',
          description: 'The process of carrying out government policies and services.',
        ),
      ];

      definitions = const [
        DefinitionItem(
          term: 'Constitution',
          definition: 'The fundamental set of rules and principles according to which a country is governed.',
        ),
        DefinitionItem(
          term: 'Democracy',
          definition: 'A form of government in which people participate in political decision-making.',
        ),
        DefinitionItem(
          term: 'Citizen',
          definition: 'A legally recognised member of a country with rights and responsibilities.',
        ),
        DefinitionItem(
          term: 'Government',
          definition: 'The system or group of institutions responsible for governing a country or region.',
        ),
      ];

      terms = const [
        'Constitution',
        'Democracy',
        'Government',
        'Citizen',
        'Rights',
        'Duties',
        'Administration',
      ];

      applications = const [
        'Understand the role of public institutions.',
        'Recognise citizens’ rights and responsibilities.',
        'Participate responsibly in democratic processes.',
        'Understand how government decisions affect society.',
      ];

      oneMark = [
        'Define $topicName.',
        'What is democracy?',
        'What is meant by a constitution?',
        'Mention one function of government.',
        'Who is a citizen?',
      ];

      twoMark = [
        'Write two important features of $topicName.',
        'Explain the importance of constitutional principles.',
        'Mention two responsibilities of citizens.',
        'Describe the role of a government institution briefly.',
      ];

      threeMark = [
        'Explain the significance of $topicName.',
        'Describe the role of institutions in a democracy.',
        'Explain how constitutional principles support democratic government.',
      ];

      fiveMark = [
        'Explain $topicName and its importance in Indian democracy.',
        'Discuss the role and functions of the relevant institutions.',
        'Describe the relationship between citizens, rights and government.',
      ];

      examples = const [
        WorkedExample(
          question: 'How should you explain a civics institution?',
          steps: [
            'State what the institution is.',
            'Explain its place in the government system.',
            'Describe its important functions.',
            'Explain how it serves citizens or supports democracy.',
          ],
          answer:
              'A good answer explains the institution, its position, its functions and its importance to democratic government.',
        ),
      ];

      revision = const [
        'Learn the important constitutional terms.',
        'Understand the relevant government institutions.',
        'Revise their functions and responsibilities.',
        'Connect the topic with democratic principles.',
        'Practise short and long answers.',
      ];
      break;

    default:
      objective =
          'Understand "$topicName" through its economic concepts, '
          'activities, institutions and effects on people and society.';

      explanation =
          'Economics studies how individuals and societies use limited '
          'resources to satisfy needs and wants. While studying $topicName, '
          'identify the key economic ideas, the people or institutions '
          'involved and the effects on production, distribution, income, '
          'employment or consumption where relevant.';

      concepts = const [
        ContentPoint(
          title: 'Resources',
          description: 'Understand the resources used in economic activities.',
        ),
        ContentPoint(
          title: 'Production',
          description: 'Study how goods and services are produced.',
        ),
        ContentPoint(
          title: 'Distribution',
          description: 'Understand how goods, services and income are distributed.',
        ),
        ContentPoint(
          title: 'Consumption',
          description: 'Study how individuals and households use goods and services.',
        ),
        ContentPoint(
          title: 'Economic development',
          description: 'Understand improvements in income, opportunities and living conditions.',
        ),
      ];

      definitions = const [
        DefinitionItem(
          term: 'Economics',
          definition: 'The study of how people and societies use scarce resources.',
        ),
        DefinitionItem(
          term: 'Production',
          definition: 'The process of creating goods and providing services.',
        ),
        DefinitionItem(
          term: 'Consumption',
          definition: 'The use of goods and services to satisfy needs and wants.',
        ),
        DefinitionItem(
          term: 'Economic growth',
          definition: 'An increase in the production of goods and services in an economy over time.',
        ),
      ];

      terms = const [
        'Economics',
        'Resources',
        'Production',
        'Distribution',
        'Consumption',
        'Income',
        'Development',
      ];

      applications = const [
        'Understand household and business decisions.',
        'Recognise the role of resources in production.',
        'Relate economic concepts to daily life.',
        'Understand how economic policies affect society.',
      ];

      oneMark = [
        'Define $topicName.',
        'What is economics?',
        'What is production?',
        'Define consumption.',
        'Mention one economic activity related to the topic.',
      ];

      twoMark = [
        'Write two important features of $topicName.',
        'Explain the importance of the topic in everyday life.',
        'Mention two economic concepts related to the topic.',
        'Describe one effect of the topic on people or society.',
      ];

      threeMark = [
        'Explain the major concepts related to $topicName.',
        'Describe the importance of the topic in economic development.',
        'Explain how the topic affects individuals or society.',
      ];

      fiveMark = [
        'Explain $topicName in detail with suitable examples.',
        'Discuss the importance and effects of the topic on the economy.',
        'Describe the major concepts and their relationship with economic development.',
      ];

      examples = const [
        WorkedExample(
          question: 'How should you explain an economic concept?',
          steps: [
            'Define the concept.',
            'Identify the people or institutions involved.',
            'Explain how the process works.',
            'Give a relevant everyday example.',
            'Mention its importance or effects.',
          ],
          answer:
              'A complete economic explanation includes a definition, process, relevant example and its significance.',
        ),
      ];

      revision = const [
        'Learn the important economic definitions.',
        'Understand the main process or activity.',
        'Revise the role of people and institutions.',
        'Connect the concept with everyday life.',
        'Practise answers with suitable examples.',
      ];
  }

  return TopicContent(
    topicId: id,
    subject: 'Social Science',
    unit: unitName,
    topic: topicName,
    objective: objective,
    explanation: explanation,
    keyConcepts: concepts,
    definitions: definitions,
    formulas: const [],
    steps: [
      StepItem(
        number: 1,
        title: 'Introduction',
        description: 'Understand the meaning and scope of $topicName.',
      ),
      StepItem(
        number: 2,
        title: 'Main concepts',
        description: 'Identify the important ideas and terms.',
      ),
      StepItem(
        number: 3,
        title: 'Understand relationships',
        description: 'Connect the topic with relevant events, places, institutions or activities.',
      ),
      StepItem(
        number: 4,
        title: 'Examples and applications',
        description: 'Study relevant examples and their significance.',
      ),
      StepItem(
        number: 5,
        title: 'Exam preparation',
        description: 'Practise short and long answers.',
      ),
      StepItem(
        number: 6,
        title: 'Revision',
        description: 'Review definitions, key concepts and important points.',
      ),
    ],
    workedExamples: examples,
    applications: applications,
    commonMistakes: const [
      'Do not confuse important terms or definitions.',
      'Read the question carefully before answering.',
      'Use relevant examples to support explanations.',
      'For history, arrange events in the correct sequence.',
      'For geography, use maps and diagrams where appropriate.',
      'For civics, distinguish the functions of institutions.',
      'For economics, explain concepts clearly and use relevant examples.',
    ],
    importantTerms: terms,
    examQuestions: ExamQuestionGroup(
      oneMark: oneMark,
      twoMark: twoMark,
      threeMark: threeMark,
      fiveMark: fiveMark,
    ),
    quickRevision: revision,
  );
}

/// Creates content using the curriculum's existing topic IDs and names.
Map<String, TopicContent> _buildSubjectMap(String subjectId) {
  final subject = curriculumSubjects.firstWhere(
    (item) => item.id == subjectId,
  );

  return {
    for (final unit in subject.units)
      for (final topic in unit.topics)
        topic.id: subjectId == 'english'
            ? _buildEnglishContent(
                id: topic.id,
                unitName: unit.name,
                topicName: topic.name,
              )
            : _buildSocialScienceContent(
                id: topic.id,
                unitName: unit.name,
                topicName: topic.name,
              ),
  };
}

/// All English topic entries from curriculum_data.dart.
final Map<String, TopicContent> englishTopicContentMap =
    _buildSubjectMap('english');

/// All Social Science topic entries from curriculum_data.dart.
final Map<String, TopicContent> socialScienceTopicContentMap =
    _buildSubjectMap('social_science');