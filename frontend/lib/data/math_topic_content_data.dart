// lib/data/math_topic_content_data.dart
// LEARNQUEST - CLASS 10 TAMIL NADU STATE BOARD
// COMPLETE MATHEMATICS TOPIC CONTENT

import 'topic_content_data.dart';

TopicContent _mathTopic({
  required String id,
  required String unit,
  required String topic,
  required String objective,
  required String explanation,
  required List<String> concepts,
  required List<String> definitions,
  required List<String> formulas,
  required List<String> examples,
  required List<String> applications,
  required List<String> mistakes,
  required List<String> revision,
}) {
  return TopicContent(
    topicId: id,
    subject: 'Mathematics',
    unit: unit,
    topic: topic,
    objective: objective,
    explanation: explanation,
    keyConcepts: concepts.map((e) {
      final parts = e.split('|');
      return ContentPoint(
        title: parts.first,
        description: parts.length > 1 ? parts[1] : '',
      );
    }).toList(),
    definitions: definitions.map((e) {
      final parts = e.split('|');
      return DefinitionItem(
        term: parts.first,
        definition: parts.length > 1 ? parts[1] : '',
      );
    }).toList(),
    formulas: formulas.map((e) {
      final parts = e.split('|');
      return FormulaItem(
        name: parts[0],
        formula: parts.length > 1 ? parts[1] : '',
        explanation: parts.length > 2 ? parts[2] : '',
      );
    }).toList(),
    steps: [
      StepItem(
        number: 1,
        title: 'Understand the concept',
        description: 'Read the explanation and identify the given mathematical information.',
      ),
      StepItem(
        number: 2,
        title: 'Identify the formula',
        description: 'Select the relevant definition, formula or mathematical property.',
      ),
      StepItem(
        number: 3,
        title: 'Substitute the values',
        description: 'Substitute the given values carefully and maintain the correct order of operations.',
      ),
      StepItem(
        number: 4,
        title: 'Solve step by step',
        description: 'Show each calculation clearly and simplify the result.',
      ),
      StepItem(
        number: 5,
        title: 'Verify the answer',
        description: 'Check the result using the original condition or a suitable mathematical method.',
      ),
    ],
    workedExamples: examples.map((e) {
      final parts = e.split('|');
      return WorkedExample(
        question: parts[0],
        steps: parts.length > 2 ? parts[1].split(';') : [],
        answer: parts.length > 2 ? parts[2] : '',
      );
    }).toList(),
    applications: applications,
    commonMistakes: mistakes,
    importantTerms: definitions.map((e) => e.split('|').first).toList(),
    examQuestions: ExamQuestionGroup(
      oneMark: [
        'Define $topic.',
        'Write one important formula or property related to $topic.',
      ],
      twoMark: [
        'Explain the important concepts involved in $topic.',
        'Solve a basic problem based on $topic.',
      ],
      threeMark: [
        'Solve a problem based on $topic showing all necessary steps.',
        'Explain the method used to solve a problem from $topic.',
      ],
      fiveMark: [
        'Explain $topic with suitable mathematical examples and step-by-step solutions.',
        'Solve a detailed examination problem based on $topic.',
      ],
    ),
    quickRevision: revision,
  );
}

final Map<String, TopicContent> mathematicsTopicContentMap = {
  // ============================================================
  // CHAPTER 1 - RELATIONS AND FUNCTIONS
  // ============================================================

  'math_1_1': _mathTopic(
    id: 'math_1_1',
    unit: 'Chapter 1 - Relations and Functions',
    topic: 'Relations',
    objective: 'Understand Cartesian products and relations between sets.',
    explanation: 'A relation from set A to set B is a subset of the Cartesian product A × B. The Cartesian product contains all possible ordered pairs whose first element belongs to A and second element belongs to B.',
    concepts: [
      'Ordered Pair|An ordered pair (a,b) has a first and second component. Order matters.',
      'Cartesian Product|A × B is the set of all possible ordered pairs.',
      'Relation|A relation is any subset of a Cartesian product.',
      'Domain|The set of first components of the ordered pairs.',
      'Range|The set of second components of the ordered pairs.',
    ],
    definitions: [
      'Cartesian Product|A × B = {(a,b) : a ∈ A and b ∈ B}.',
      'Relation|A relation from A to B is a subset of A × B.',
      'Domain|The set of all first elements in a relation.',
      'Range|The set of all second elements in a relation.',
    ],
    formulas: [
      'Cartesian Product|A × B = {(a,b) : a ∈ A, b ∈ B}|Forms all possible ordered pairs.',
      'Number of ordered pairs|n(A × B) = n(A) × n(B)|Multiply the number of elements in the two sets.',
    ],
    examples: [
      'Let A={1,2}, B={a,b}. Find A × B.|Pair each element of A with every element of B.|A × B = {(1,a),(1,b),(2,a),(2,b)}.',
      'If A={1,2,3} and R={(1,2),(2,3)}, find the domain and range.|Collect first components and second components separately.|Domain={1,2}; Range={2,3}.',
    ],
    applications: [
      'Representing relationships between students and subjects.',
      'Representing connections between cities and transport routes.',
    ],
    mistakes: [
      'Changing the order of elements in an ordered pair.',
      'Confusing the domain with the range.',
    ],
    revision: [
      'A relation is a subset of a Cartesian product.',
      'Order matters in ordered pairs.',
      'Domain contains first components.',
      'Range contains second components.',
    ],
  ),

  'math_1_2': _mathTopic(
    id: 'math_1_2',
    unit: 'Chapter 1 - Relations and Functions',
    topic: 'Types of Relations',
    objective: 'Identify different properties of relations.',
    explanation: 'Relations can be studied using properties such as reflexivity, symmetry and transitivity. An equivalence relation satisfies all three properties.',
    concepts: [
      'Reflexive|Every element is related to itself.',
      'Symmetric|If a is related to b, then b is related to a.',
      'Transitive|If a is related to b and b to c, then a is related to c.',
      'Equivalence Relation|A relation that is reflexive, symmetric and transitive.',
    ],
    definitions: [
      'Reflexive Relation|For every a in A, (a,a) belongs to R.',
      'Symmetric Relation|If (a,b) belongs to R, then (b,a) belongs to R.',
      'Transitive Relation|If (a,b) and (b,c) belong to R, then (a,c) belongs to R.',
      'Equivalence Relation|A relation satisfying reflexive, symmetric and transitive properties.',
    ],
    formulas: [
      'Reflexive| (a,a) ∈ R for every a ∈ A|Check all diagonal pairs.',
      'Symmetric| (a,b) ∈ R ⇒ (b,a) ∈ R|Check reverse ordered pairs.',
      'Transitive| (a,b),(b,c) ∈ R ⇒ (a,c) ∈ R|Check connected pairs.',
    ],
    examples: [
      'Let A={1,2} and R={(1,1),(2,2)}. Is R reflexive?|Check whether every element is related to itself.|Yes. Both (1,1) and (2,2) are present.',
      'Let R={(1,2),(2,1)}. Is R symmetric?|Check whether the reverse of every pair is present.|Yes, the reverse pair of (1,2) is (2,1), and vice versa.',
    ],
    applications: [
      'Grouping objects that share an equivalence property.',
      'Classifying numbers according to a common mathematical property.',
    ],
    mistakes: [
      'Checking only one element for reflexivity.',
      'Checking symmetry without checking reverse pairs.',
      'Assuming a relation is an equivalence relation when one property fails.',
    ],
    revision: [
      'Reflexive: self-pairs are present.',
      'Symmetric: reverse pairs are present.',
      'Transitive: connected pairs imply the direct pair.',
      'Equivalence: all three properties hold.',
    ],
  ),

  'math_1_3': _mathTopic(
    id: 'math_1_3',
    unit: 'Chapter 1 - Relations and Functions',
    topic: 'Functions',
    objective: 'Understand a function as a special relation.',
    explanation: 'A function from A to B assigns exactly one output in B to every input in A. Every element of the domain must have an image, and one input cannot have two different images.',
    concepts: [
      'Function|A special relation assigning exactly one output to each input.',
      'Domain|The set of all inputs.',
      'Codomain|The target set of a function.',
      'Range|The set of actual outputs.',
      'Image|The output corresponding to an input.',
    ],
    definitions: [
      'Function|A relation in which every domain element has exactly one image.',
      'Domain|The set of permitted inputs.',
      'Codomain|The target set of the function.',
      'Range|The set of values actually attained.',
    ],
    formulas: [
      'Function Notation|f: A → B|A function maps elements of A into B.',
      'Image|y = f(x)|The output corresponding to input x.',
    ],
    examples: [
      'Let A={1,2,3}, B={a,b}, f={(1,a),(2,a),(3,b)}. Is f a function?|Check that every input appears exactly once with one output.|Yes. Every element of A has exactly one image.',
      'Is R={(1,a),(1,b),(2,a)} a function from {1,2} to {a,b}?|Check whether input 1 has more than one output.|No. Input 1 has two different outputs.',
    ],
    applications: [
      'Mapping a student roll number to a student.',
      'Mapping a number to its square.',
      'Mapping a product code to a product.',
    ],
    mistakes: [
      'Thinking that different inputs cannot share an output.',
      'Forgetting that every domain element must have an output.',
      'Confusing codomain with range.',
    ],
    revision: [
      'A function is a special relation.',
      'Every input has exactly one output.',
      'Different inputs may share an output.',
      'The range is a subset of the codomain.',
    ],
  ),

  'math_1_4': _mathTopic(
    id: 'math_1_4',
    unit: 'Chapter 1 - Relations and Functions',
    topic: 'Types of Functions',
    objective: 'Identify one-one, many-one, into and onto functions.',
    explanation: 'A one-one function maps distinct inputs to distinct outputs. A many-one function allows different inputs to share an output. An onto function has its range equal to its codomain. An into function does not cover the entire codomain.',
    concepts: [
      'One-one|Different inputs have different images.',
      'Many-one|Different inputs may share the same image.',
      'Onto|Every codomain element is attained.',
      'Into|At least one codomain element is not attained.',
    ],
    definitions: [
      'One-one Function|f(a)=f(b) implies a=b.',
      'Many-one Function|Two or more distinct inputs have the same image.',
      'Onto Function|The range equals the codomain.',
      'Into Function|The range is a proper subset of the codomain.',
    ],
    formulas: [
      'One-one Test|f(a)=f(b) ⇒ a=b|Equal outputs must come from equal inputs.',
      'Onto Test|Range(f)=B|Every codomain element must be attained.',
    ],
    examples: [
      'Let A={1,2}, B={a,b,c}, f={(1,a),(2,b)}. Classify f.|The inputs have different images. The range is {a,b}, not the entire codomain.|It is one-one and into.',
      'Let A={1,2,3}, B={a,b}, f={(1,a),(2,a),(3,b)}. Classify f.|Two inputs share a, and the range equals B.|It is many-one and onto.',
    ],
    applications: [
      'One-one mappings can represent unique identification numbers.',
      'Many-one mappings can represent students receiving the same grade.',
      'Onto mappings ensure every target category is represented.',
    ],
    mistakes: [
      'Confusing one-one with onto.',
      'Assuming many-one relations cannot be functions.',
      'Checking onto without comparing range and codomain.',
    ],
    revision: [
      'One-one: distinct inputs have distinct outputs.',
      'Many-one: different inputs share an output.',
      'Onto: range equals codomain.',
      'Into: range is a proper subset of codomain.',
    ],
  ),

  // ============================================================
  // CHAPTER 2 - NUMBERS AND SEQUENCES
  // ============================================================

  'math_2_1': _mathTopic(
    id: 'math_2_1',
    unit: 'Chapter 2 - Numbers and Sequences',
    topic: 'Numbers',
    objective: 'Understand real numbers and their properties.',
    explanation: 'Real numbers include rational and irrational numbers. Rational numbers can be expressed as p/q where q is non-zero. Irrational numbers cannot be expressed as a ratio of two integers.',
    concepts: [
      'Natural Numbers|Counting numbers.',
      'Integers|Positive numbers, negative numbers and zero.',
      'Rational Numbers|Numbers expressible as p/q, q ≠ 0.',
      'Irrational Numbers|Numbers that cannot be expressed as a ratio of integers.',
      'Real Numbers|The collection of rational and irrational numbers.',
    ],
    definitions: [
      'Rational Number|A number expressible as p/q where p and q are integers and q is non-zero.',
      'Irrational Number|A number with a non-terminating, non-recurring decimal expansion.',
      'Real Number|Any rational or irrational number.',
    ],
    formulas: [
      'Rational Form|p/q, q ≠ 0|Standard fractional representation.',
    ],
    examples: [
      'Classify 3/4.|It is a ratio of two integers with non-zero denominator.|3/4 is rational.',
      'Classify √2.|√2 cannot be expressed as a ratio of two integers.|√2 is irrational.',
    ],
    applications: [
      'Fractions are used in measurements and sharing.',
      'Irrational numbers occur in geometry and circle calculations.',
    ],
    mistakes: [
      'Treating every decimal as irrational.',
      'Forgetting that terminating decimals are rational.',
    ],
    revision: [
      'Real numbers include rational and irrational numbers.',
      'A rational number has the form p/q.',
      'An irrational decimal is non-terminating and non-recurring.',
    ],
  ),

  'math_2_2': _mathTopic(
    id: 'math_2_2',
    unit: 'Chapter 2 - Numbers and Sequences',
    topic: 'Sequences',
    objective: 'Recognise patterns and describe sequences.',
    explanation: 'A sequence is an ordered list of numbers arranged according to a rule. Each number is called a term. A sequence may be finite or infinite.',
    concepts: [
      'Sequence|An ordered list of terms.',
      'Term|An individual number in a sequence.',
      'Pattern|The rule connecting successive terms.',
      'Nth Term|The general expression for the term at position n.',
    ],
    definitions: [
      'Sequence|An ordered arrangement of numbers following a rule.',
      'Nth Term|The expression used to find a term at a given position.',
    ],
    formulas: [
      'General Term|aₙ|Represents the nth term.',
    ],
    examples: [
      'Find the next two terms: 2,4,6,8,...|The sequence increases by 2 each time.|10,12.',
      'Find the next term: 3,6,12,24,...|Each term is multiplied by 2.|48.',
    ],
    applications: [
      'Number patterns in calendars.',
      'Repeated growth patterns.',
      'Arranging objects in rows.',
    ],
    mistakes: [
      'Ignoring the order of terms.',
      'Assuming a pattern without checking several terms.',
    ],
    revision: [
      'A sequence is an ordered list.',
      'Each number is a term.',
      'Identify the rule before finding the next term.',
    ],
  ),

  'math_2_3': _mathTopic(
    id: 'math_2_3',
    unit: 'Chapter 2 - Numbers and Sequences',
    topic: 'Arithmetic Progression',
    objective: 'Find common differences and terms of an arithmetic progression.',
    explanation: 'An arithmetic progression is a sequence in which the difference between consecutive terms is constant. This constant is called the common difference.',
    concepts: [
      'First Term|The starting term a.',
      'Common Difference|The constant difference d between consecutive terms.',
      'Nth Term|The term at position n.',
      'Sum|The total of a specified number of terms.',
    ],
    definitions: [
      'Arithmetic Progression|A sequence with a constant difference between consecutive terms.',
      'Common Difference|The difference between a term and its preceding term.',
    ],
    formulas: [
      'Common Difference|d = a₂ − a₁|Subtract consecutive terms.',
      'Nth Term|aₙ = a + (n−1)d|Find any term.',
      'Sum|Sₙ = n/2 [2a+(n−1)d]|Sum of n terms.',
    ],
    examples: [
      'Find the 10th term of 2,5,8,11,...|Here a=2, d=3. Substitute n=10.|a₁₀=2+9(3)=29.',
      'Find the sum of the first 5 terms of 1,3,5,7,9.|Add the five terms or use the AP sum formula.|S₅=25.',
    ],
    applications: [
      'Regular savings with a fixed increase.',
      'Rows of seats with a fixed number added per row.',
    ],
    mistakes: [
      'Using the wrong common difference.',
      'Substituting n instead of n−1 in the nth-term formula.',
    ],
    revision: [
      'AP has a constant common difference.',
      'aₙ = a + (n−1)d.',
      'Sₙ = n/2 [2a+(n−1)d].',
    ],
  ),

  'math_2_4': _mathTopic(
    id: 'math_2_4',
    unit: 'Chapter 2 - Numbers and Sequences',
    topic: 'Geometric Progression',
    objective: 'Identify the common ratio and calculate terms of a geometric progression.',
    explanation: 'A geometric progression is a sequence in which each term after the first is obtained by multiplying the preceding term by a fixed non-zero number called the common ratio.',
    concepts: [
      'First Term|The initial term a.',
      'Common Ratio|The constant ratio r between consecutive terms.',
      'Nth Term|The term at position n.',
    ],
    definitions: [
      'Geometric Progression|A sequence with a constant ratio between consecutive non-zero terms.',
      'Common Ratio|The ratio of a term to its preceding term.',
    ],
    formulas: [
      'Common Ratio|r = a₂/a₁|Divide consecutive terms.',
      'Nth Term|aₙ = arⁿ⁻¹|Find a specified term.',
      'Finite Sum|Sₙ = a(rⁿ−1)/(r−1), r ≠ 1|Sum of n terms.',
    ],
    examples: [
      'Find the 5th term of 2,6,18,54,...|Here a=2 and r=3. Use aₙ=arⁿ⁻¹.|a₅=2×3⁴=162.',
      'Find the common ratio of 5,10,20,40,...|Divide the second term by the first.|r=10/5=2.',
    ],
    applications: [
      'Compound growth.',
      'Repeated multiplication patterns.',
      'Population growth models.',
    ],
    mistakes: [
      'Using subtraction instead of division to find the ratio.',
      'Using n instead of n−1 in the nth-term formula.',
    ],
    revision: [
      'GP has a constant common ratio.',
      'r = a₂/a₁.',
      'aₙ = arⁿ⁻¹.',
    ],
  ),

  // ============================================================
  // CHAPTER 3 - ALGEBRA
  // ============================================================

  'math_3_1': _mathTopic(
    id: 'math_3_1',
    unit: 'Chapter 3 - Algebra',
    topic: 'Algebraic Expressions',
    objective: 'Understand variables, constants, coefficients and algebraic expressions.',
    explanation: 'An algebraic expression is formed using variables, constants and mathematical operations. Like terms have the same variables raised to the same powers.',
    concepts: [
      'Variable|A symbol representing an unknown or changing value.',
      'Constant|A fixed numerical value.',
      'Coefficient|The numerical factor multiplying a variable.',
      'Like Terms|Terms with identical variable parts.',
    ],
    definitions: [
      'Algebraic Expression|A combination of variables, constants and operations.',
      'Coefficient|The numerical multiplier of a term.',
      'Like Terms|Terms having the same variables with the same powers.',
    ],
    formulas: [
      'Distributive Law|a(b+c)=ab+ac|Multiply the outside term by each inside term.',
    ],
    examples: [
      'Simplify 3x+2x−4.|Combine like terms.|5x−4.',
      'Expand 2(x+3).|Apply the distributive law.|2x+6.',
    ],
    applications: [
      'Representing unknown quantities.',
      'Writing formulas for costs and measurements.',
    ],
    mistakes: [
      'Combining unlike terms.',
      'Forgetting to multiply every term inside brackets.',
    ],
    revision: [
      'Variables represent values.',
      'Coefficients multiply variables.',
      'Only like terms can be combined.',
    ],
  ),

  'math_3_2': _mathTopic(
    id: 'math_3_2',
    unit: 'Chapter 3 - Algebra',
    topic: 'Polynomials',
    objective: 'Identify and work with polynomial expressions.',
    explanation: 'A polynomial is an algebraic expression whose variable exponents are non-negative integers. The highest exponent with a non-zero coefficient is its degree.',
    concepts: [
      'Term|A part of a polynomial separated by plus or minus signs.',
      'Degree|The highest exponent of the variable.',
      'Coefficient|The numerical multiplier of a term.',
      'Constant Term|A term without a variable.',
    ],
    definitions: [
      'Polynomial|An expression with non-negative integer powers of variables.',
      'Degree|The highest power of the variable with a non-zero coefficient.',
      'Zero of a Polynomial|A value of the variable for which the polynomial becomes zero.',
    ],
    formulas: [
      'Remainder Theorem|Remainder on division by (x−a) is p(a)|Substitute x=a.',
      'Factor Theorem|p(a)=0 implies (x−a) is a factor|Test a possible root.',
    ],
    examples: [
      'Find the degree of 4x³+2x²−7.|Identify the highest exponent.|Degree is 3.',
      'Find p(2) for p(x)=x²+3x+1.|Substitute x=2.|p(2)=4+6+1=11.',
    ],
    applications: [
      'Modelling relationships between quantities.',
      'Solving equations and finding roots.',
    ],
    mistakes: [
      'Taking the number of terms as the degree.',
      'Including a zero coefficient term as the highest degree.',
    ],
    revision: [
      'Degree is the highest power.',
      'A zero of a polynomial makes its value zero.',
      'Use substitution carefully.',
    ],
  ),

  'math_3_3': _mathTopic(
    id: 'math_3_3',
    unit: 'Chapter 3 - Algebra',
    topic: 'Equations',
    objective: 'Solve equations while maintaining equality.',
    explanation: 'An equation states that two expressions are equal. Solving an equation means finding the value or values of the variable that make the equality true.',
    concepts: [
      'Variable|The unknown quantity.',
      'Solution|A value satisfying the equation.',
      'Equality|The two sides have the same value.',
    ],
    definitions: [
      'Equation|A mathematical statement that two expressions are equal.',
      'Solution|A value that makes an equation true.',
    ],
    formulas: [
      'Linear Equation|ax+b=0, a ≠ 0|A first-degree equation.',
    ],
    examples: [
      'Solve 2x+3=11.|Subtract 3 from both sides, then divide by 2.|x=4.',
      'Solve 5x−7=13.|Add 7 to both sides and divide by 5.|x=4.',
    ],
    applications: [
      'Finding unknown prices.',
      'Solving distance and measurement problems.',
    ],
    mistakes: [
      'Changing only one side of an equation.',
      'Making sign errors while transposing terms.',
    ],
    revision: [
      'Perform the same operation on both sides.',
      'Isolate the unknown.',
      'Check the answer by substitution.',
    ],
  ),

  'math_3_4': _mathTopic(
    id: 'math_3_4',
    unit: 'Chapter 3 - Algebra',
    topic: 'Quadratic Equations',
    objective: 'Solve quadratic equations using factorisation and the quadratic formula.',
    explanation: 'A quadratic equation in one variable has the standard form ax²+bx+c=0, where a is non-zero. Its solutions are called roots.',
    concepts: [
      'Quadratic Equation|An equation of degree two.',
      'Roots|Values satisfying the quadratic equation.',
      'Discriminant|The expression b²−4ac.',
    ],
    definitions: [
      'Quadratic Equation|An equation ax²+bx+c=0 with a≠0.',
      'Discriminant|D=b²−4ac, used to study the nature of roots.',
    ],
    formulas: [
      'Quadratic Formula|x=(-b±√(b²−4ac))/(2a)|Finds the roots.',
      'Discriminant|D=b²−4ac|Determines the nature of roots.',
    ],
    examples: [
      'Solve x²−5x+6=0.|Factorise as (x−2)(x−3)=0.|x=2 or x=3.',
      'Solve x²−4=0.|Use difference of squares: (x−2)(x+2)=0.|x=2 or x=−2.',
    ],
    applications: [
      'Area problems involving unknown dimensions.',
      'Problems involving products of two quantities.',
    ],
    mistakes: [
      'Forgetting the ± sign in the quadratic formula.',
      'Using the wrong values of a, b and c.',
      'Making errors while factorising.',
    ],
    revision: [
      'Standard form: ax²+bx+c=0.',
      'Quadratic formula uses ±.',
      'Discriminant: b²−4ac.',
    ],
  ),

  // ============================================================
  // CHAPTER 4 - GEOMETRY
  // ============================================================

  'math_4_1': _mathTopic(
    id: 'math_4_1',
    unit: 'Chapter 4 - Geometry',
    topic: 'Geometry Basics',
    objective: 'Recall basic geometric terms and properties of figures.',
    explanation: 'Geometry studies points, lines, angles, triangles, circles and other figures. Geometric properties help establish relationships and solve problems.',
    concepts: [
      'Point|An exact position with no dimensions.',
      'Line|A straight path extending in both directions.',
      'Angle|A figure formed by two rays with a common endpoint.',
      'Triangle|A polygon with three sides.',
    ],
    definitions: [
      'Line Segment|A part of a line with two endpoints.',
      'Angle|The inclination between two rays sharing a common endpoint.',
      'Triangle|A three-sided polygon.',
    ],
    formulas: [
      'Triangle Angle Sum|A+B+C=180°|Interior angles of a triangle.',
    ],
    examples: [
      'Two angles of a triangle are 50° and 60°. Find the third angle.|Subtract their sum from 180°.|70°.',
    ],
    applications: [
      'Architecture and construction.',
      'Drawing plans and geometric designs.',
    ],
    mistakes: [
      'Confusing a line with a line segment.',
      'Forgetting that triangle angles add to 180°.',
    ],
    revision: [
      'A triangle has three sides.',
      'Interior angles of a triangle total 180°.',
    ],
  ),

  'math_4_2': _mathTopic(
    id: 'math_4_2',
    unit: 'Chapter 4 - Geometry',
    topic: 'Similar Figures',
    objective: 'Understand similarity and proportional corresponding sides.',
    explanation: 'Similar figures have the same shape. Their corresponding angles are equal and corresponding sides are proportional.',
    concepts: [
      'Similarity|Figures have the same shape.',
      'Corresponding Angles|Matching angles in two figures.',
      'Scale Factor|The ratio of corresponding side lengths.',
    ],
    definitions: [
      'Similar Figures|Figures with equal corresponding angles and proportional corresponding sides.',
      'Scale Factor|The ratio between corresponding lengths.',
    ],
    formulas: [
      'Side Ratio|AB/DE = BC/EF = AC/DF|For corresponding sides of similar triangles.',
    ],
    examples: [
      'Two similar triangles have corresponding sides 3 cm and 6 cm. Find the scale factor.|Divide the second length by the first.|Scale factor = 2.',
    ],
    applications: [
      'Map scaling.',
      'Model buildings.',
      'Enlarging photographs.',
    ],
    mistakes: [
      'Comparing non-corresponding sides.',
      'Assuming equal area when figures are similar.',
    ],
    revision: [
      'Similar figures have equal corresponding angles.',
      'Corresponding sides are proportional.',
    ],
  ),

  'math_4_3': _mathTopic(
    id: 'math_4_3',
    unit: 'Chapter 4 - Geometry',
    topic: 'Theorems',
    objective: 'Understand and apply geometric theorems.',
    explanation: 'A theorem is a mathematical statement established through logical reasoning. Geometry theorems are applied to prove relationships involving angles, sides and figures.',
    concepts: [
      'Theorem|A statement proved using logical reasoning.',
      'Proof|A sequence of justified mathematical steps.',
      'Given|Information supplied in a problem.',
      'Conclusion|The statement to be established.',
    ],
    definitions: [
      'Theorem|A mathematical statement that has been proved.',
      'Proof|A logical demonstration establishing a statement.',
    ],
    formulas: [
      'Proof Structure|Given → Reasoning → Conclusion|Organise a geometric proof.',
    ],
    examples: [
      'If two angles of a triangle are equal, what can be concluded about the opposite sides?|Apply the isosceles triangle property.|The opposite sides are equal.',
    ],
    applications: [
      'Proving properties of structures.',
      'Establishing geometric relationships.',
    ],
    mistakes: [
      'Writing a conclusion without justification.',
      'Using a theorem without checking its conditions.',
    ],
    revision: [
      'A theorem must be proved.',
      'Use valid reasons at every step.',
    ],
  ),

  'math_4_4': _mathTopic(
    id: 'math_4_4',
    unit: 'Chapter 4 - Geometry',
    topic: 'Geometrical Constructions',
    objective: 'Understand accurate geometric constructions using instruments.',
    explanation: 'Geometrical constructions use instruments such as a ruler and compass to construct figures satisfying specified conditions.',
    concepts: [
      'Compass|Used to draw arcs and circles.',
      'Ruler|Used to draw straight line segments.',
      'Construction|A geometric figure drawn to satisfy given conditions.',
    ],
    definitions: [
      'Geometrical Construction|The accurate drawing of a figure using permitted instruments.',
      'Perpendicular|Two lines meeting at a right angle.',
    ],
    formulas: [
      'Right Angle|90°|A perpendicular intersection forms a right angle.',
    ],
    examples: [
      'Construct a perpendicular bisector of a line segment.|Draw equal-radius arcs from both endpoints and join their intersections.|The joining line bisects the segment at 90°.',
    ],
    applications: [
      'Technical drawing.',
      'Architectural planning.',
      'Engineering diagrams.',
    ],
    mistakes: [
      'Changing compass width unnecessarily.',
      'Drawing inaccurate arcs.',
      'Not marking construction points.',
    ],
    revision: [
      'Use ruler and compass accurately.',
      'Keep construction arcs visible.',
      'Mark the final construction clearly.',
    ],
  ),

  // ============================================================
  // CHAPTER 5 - COORDINATE GEOMETRY
  // ============================================================

  'math_5_1': _mathTopic(
    id: 'math_5_1',
    unit: 'Chapter 5 - Coordinate Geometry',
    topic: 'Coordinate System',
    objective: 'Locate points using Cartesian coordinates.',
    explanation: 'The Cartesian coordinate system uses two perpendicular number lines called axes. A point is represented by an ordered pair (x,y).',
    concepts: [
      'X-axis|The horizontal axis.',
      'Y-axis|The vertical axis.',
      'Origin|The point (0,0).',
      'Quadrant|One of the four regions formed by the axes.',
    ],
    definitions: [
      'Coordinate|An ordered pair locating a point.',
      'Origin|The intersection of the coordinate axes.',
      'Quadrant|A region of the Cartesian plane.',
    ],
    formulas: [
      'Point|P=(x,y)|x is the abscissa and y is the ordinate.',
    ],
    examples: [
      'In which quadrant is (3,4)?|Both coordinates are positive.|First quadrant.',
      'In which quadrant is (−2,5)?|x is negative and y is positive.|Second quadrant.',
    ],
    applications: [
      'Maps and navigation.',
      'Graph plotting.',
      'Representing data visually.',
    ],
    mistakes: [
      'Reversing x and y coordinates.',
      'Confusing the axes and quadrants.',
    ],
    revision: [
      'Origin is (0,0).',
      'Write x-coordinate before y-coordinate.',
      'There are four quadrants.',
    ],
  ),

  'math_5_2': _mathTopic(
    id: 'math_5_2',
    unit: 'Chapter 5 - Coordinate Geometry',
    topic: 'Distance Formula',
    objective: 'Calculate the distance between two points.',
    explanation: 'The distance between two points is obtained using the Pythagorean theorem applied to the horizontal and vertical differences.',
    concepts: [
      'Horizontal Difference|Difference between x-coordinates.',
      'Vertical Difference|Difference between y-coordinates.',
      'Distance|Length of the line segment joining two points.',
    ],
    definitions: [
      'Distance Formula|A formula for finding the length between two coordinate points.',
    ],
    formulas: [
      'Distance|d=√((x₂−x₁)²+(y₂−y₁)²)|Distance between (x₁,y₁) and (x₂,y₂).',
    ],
    examples: [
      'Find the distance between (0,0) and (3,4).|Substitute into the distance formula.|d=√(9+16)=5 units.',
      'Find the distance between (1,2) and (4,6).|Calculate the coordinate differences.|d=√(9+16)=5 units.',
    ],
    applications: [
      'Finding distances on maps.',
      'Measuring positions in coordinate diagrams.',
    ],
    mistakes: [
      'Forgetting to square coordinate differences.',
      'Taking the square root incorrectly.',
    ],
    revision: [
      'Subtract corresponding coordinates.',
      'Square both differences.',
      'Add and take the square root.',
    ],
  ),

  'math_5_3': _mathTopic(
    id: 'math_5_3',
    unit: 'Chapter 5 - Coordinate Geometry',
    topic: 'Section Formula',
    objective: 'Find the coordinates of a point dividing a line segment in a given ratio.',
    explanation: 'The section formula gives the coordinates of a point dividing a line segment internally in a specified ratio.',
    concepts: [
      'Internal Division|A point lies between the two endpoints.',
      'Ratio|The relative lengths of the two parts.',
      'Coordinates|The x and y values of the dividing point.',
    ],
    definitions: [
      'Section Formula|A formula for finding the coordinates of a point dividing a segment in a given ratio.',
    ],
    formulas: [
      'Internal Section|((mx₂+nx₁)/(m+n),(my₂+ny₁)/(m+n))|For AP:PB=m:n.',
    ],
    examples: [
      'Find the midpoint of (2,4) and (6,8).|Use the section formula with equal ratio 1:1.|(4,6).',
    ],
    applications: [
      'Finding a midpoint on a map.',
      'Dividing a line segment in a required ratio.',
    ],
    mistakes: [
      'Interchanging the ratio values.',
      'Forgetting to divide by the sum of the ratio terms.',
    ],
    revision: [
      'Identify the ratio first.',
      'Substitute x and y coordinates carefully.',
      'Use the same ratio order throughout.',
    ],
  ),

  'math_5_4': _mathTopic(
    id: 'math_5_4',
    unit: 'Chapter 5 - Coordinate Geometry',
    topic: 'Area of Triangle',
    objective: 'Find the area of a triangle using its vertex coordinates.',
    explanation: 'The area of a triangle whose vertices are given in coordinate form can be calculated using the determinant-based area formula.',
    concepts: [
      'Vertices|The three corner points of a triangle.',
      'Coordinate Area|Area calculated from vertex coordinates.',
      'Collinear Points|Points lying on the same straight line.',
    ],
    definitions: [
      'Collinear Points|Points that lie on one straight line.',
      'Area|The measure of the region enclosed by a figure.',
    ],
    formulas: [
      'Triangle Area|½|x₁(y₂−y₃)+x₂(y₃−y₁)+x₃(y₁−y₂)| |Take the absolute value of the expression.',
    ],
    examples: [
      'Find the area of a triangle with vertices (0,0), (4,0), (0,3).|Use the coordinate area formula.|Area = 6 square units.',
    ],
    applications: [
      'Land measurement.',
      'Plotting triangular regions on maps.',
    ],
    mistakes: [
      'Forgetting the absolute value.',
      'Mixing coordinate positions.',
    ],
    revision: [
      'Substitute all three vertices.',
      'Take the absolute value.',
      'Area is measured in square units.',
    ],
  ),

  // ============================================================
  // CHAPTER 6 - TRIGONOMETRY
  // ============================================================

  'math_6_1': _mathTopic(
    id: 'math_6_1',
    unit: 'Chapter 6 - Trigonometry',
    topic: 'Trigonometric Ratios',
    objective: 'Understand sine, cosine and tangent ratios in a right triangle.',
    explanation: 'Trigonometric ratios relate an acute angle of a right-angled triangle to ratios of its sides.',
    concepts: [
      'Opposite Side|Side opposite the chosen angle.',
      'Adjacent Side|Side next to the angle other than the hypotenuse.',
      'Hypotenuse|Longest side opposite the right angle.',
      'Sine|Opposite divided by hypotenuse.',
      'Cosine|Adjacent divided by hypotenuse.',
      'Tangent|Opposite divided by adjacent.',
    ],
    definitions: [
      'Sine|The ratio of opposite side to hypotenuse.',
      'Cosine|The ratio of adjacent side to hypotenuse.',
      'Tangent|The ratio of opposite side to adjacent side.',
    ],
    formulas: [
      'Sine|sin θ = opposite/hypotenuse|Side ratio.',
      'Cosine|cos θ = adjacent/hypotenuse|Side ratio.',
      'Tangent|tan θ = opposite/adjacent|Side ratio.',
    ],
    examples: [
      'In a right triangle, opposite=3 and hypotenuse=5. Find sin θ.|Use opposite/hypotenuse.|sin θ=3/5.',
    ],
    applications: [
      'Measuring heights.',
      'Surveying and navigation.',
      'Engineering and construction.',
    ],
    mistakes: [
      'Choosing the wrong opposite side.',
      'Confusing sine and cosine.',
    ],
    revision: [
      'sin θ = opposite/hypotenuse.',
      'cos θ = adjacent/hypotenuse.',
      'tan θ = opposite/adjacent.',
    ],
  ),

  'math_6_2': _mathTopic(
    id: 'math_6_2',
    unit: 'Chapter 6 - Trigonometry',
    topic: 'Trigonometric Identities',
    objective: 'Apply fundamental trigonometric identities.',
    explanation: 'Trigonometric identities are equations involving trigonometric ratios that hold for all permitted values of the angle.',
    concepts: [
      'Identity|An equality true for all permitted values.',
      'Reciprocal Ratio|A ratio defined as the reciprocal of another.',
      'Simplification|Reducing an expression using identities.',
    ],
    definitions: [
      'Trigonometric Identity|An equation involving trigonometric ratios that is always true within its domain.',
    ],
    formulas: [
      'Pythagorean Identity|sin²θ + cos²θ = 1|Fundamental identity.',
      'Tangent Identity|1 + tan²θ = sec²θ|Derived identity.',
      'Cotangent Identity|1 + cot²θ = cosec²θ|Derived identity.',
    ],
    examples: [
      'If sin θ=3/5 for an acute angle, find cos θ.|Use sin²θ+cos²θ=1 and the positive value for an acute angle.|cos θ=4/5.',
    ],
    applications: [
      'Simplifying trigonometric expressions.',
      'Solving trigonometric equations.',
    ],
    mistakes: [
      'Forgetting to square both ratios.',
      'Using an identity outside its valid domain.',
    ],
    revision: [
      'sin²θ+cos²θ=1.',
      '1+tan²θ=sec²θ.',
      '1+cot²θ=cosec²θ.',
    ],
  ),

  'math_6_3': _mathTopic(
    id: 'math_6_3',
    unit: 'Chapter 6 - Trigonometry',
    topic: 'Heights and Distances',
    objective: 'Apply trigonometric ratios to practical height and distance problems.',
    explanation: 'Heights and distances problems use angles of elevation and depression with trigonometric ratios to calculate unknown lengths.',
    concepts: [
      'Angle of Elevation|Angle measured upward from the horizontal.',
      'Angle of Depression|Angle measured downward from the horizontal.',
      'Line of Sight|The straight line from observer to object.',
    ],
    definitions: [
      'Angle of Elevation|The angle between the horizontal and an upward line of sight.',
      'Angle of Depression|The angle between the horizontal and a downward line of sight.',
    ],
    formulas: [
      'Tangent|tan θ = height/horizontal distance|Useful for right-triangle height problems.',
    ],
    examples: [
      'A tower is 10 m high and the horizontal distance is 10 m. Find the angle of elevation.|Use tan θ=10/10.|θ=45°.',
    ],
    applications: [
      'Finding building heights.',
      'Measuring distances to inaccessible objects.',
      'Surveying.',
    ],
    mistakes: [
      'Drawing the right triangle incorrectly.',
      'Confusing elevation and depression.',
      'Using the wrong side ratio.',
    ],
    revision: [
      'Draw and label the right triangle.',
      'Identify the angle and known sides.',
      'Choose the correct trigonometric ratio.',
    ],
  ),

  // ============================================================
  // CHAPTER 7 - MENSURATION
  // ============================================================

  'math_7_1': _mathTopic(
    id: 'math_7_1',
    unit: 'Chapter 7 - Mensuration',
    topic: 'Area',
    objective: 'Calculate areas of common two-dimensional figures.',
    explanation: 'Area measures the surface enclosed by a two-dimensional shape. It is expressed in square units.',
    concepts: [
      'Area|The region enclosed by a plane figure.',
      'Base|A selected side used in area calculations.',
      'Height|The perpendicular distance from base to opposite side.',
    ],
    definitions: [
      'Area|The measure of a two-dimensional region.',
    ],
    formulas: [
      'Rectangle|A = l × b|Length multiplied by breadth.',
      'Triangle|A = ½ × b × h|Half the product of base and height.',
      'Circle|A = πr²|π multiplied by radius squared.',
    ],
    examples: [
      'Find the area of a rectangle of length 8 cm and breadth 5 cm.|Multiply length and breadth.|40 cm².',
      'Find the area of a triangle with base 6 cm and height 4 cm.|Use half times base times height.|12 cm².',
    ],
    applications: [
      'Flooring and painting.',
      'Land measurement.',
      'Material estimation.',
    ],
    mistakes: [
      'Using length units instead of square units.',
      'Forgetting the half in triangle area.',
    ],
    revision: [
      'Rectangle area = l × b.',
      'Triangle area = ½bh.',
      'Circle area = πr².',
    ],
  ),

  'math_7_2': _mathTopic(
    id: 'math_7_2',
    unit: 'Chapter 7 - Mensuration',
    topic: 'Surface Area',
    objective: 'Calculate the surface area of three-dimensional solids.',
    explanation: 'Surface area is the total area covering the outside of a solid. It may be calculated as curved surface area or total surface area.',
    concepts: [
      'Curved Surface Area|Area of the curved portion.',
      'Total Surface Area|Area of all outside surfaces.',
      'Solid|A three-dimensional object.',
    ],
    definitions: [
      'Surface Area|The total area of the outer surfaces of a solid.',
      'Total Surface Area|The sum of all surface areas including bases.',
    ],
    formulas: [
      'Cube|TSA = 6a²|Six equal square faces.',
      'Cuboid|TSA = 2(lb+bh+hl)|Sum of six rectangular faces.',
      'Cylinder|CSA = 2πrh|Curved surface area.',
      'Cylinder|TSA = 2πr(r+h)|Total surface area.',
    ],
    examples: [
      'Find the total surface area of a cube of side 2 cm.|Use 6a².|6×4=24 cm².',
    ],
    applications: [
      'Painting containers.',
      'Wrapping boxes.',
      'Estimating sheet material.',
    ],
    mistakes: [
      'Confusing curved and total surface area.',
      'Using the wrong dimensions.',
    ],
    revision: [
      'Identify the solid first.',
      'Choose the correct surface area formula.',
      'Use square units.',
    ],
  ),

  'math_7_3': _mathTopic(
    id: 'math_7_3',
    unit: 'Chapter 7 - Mensuration',
    topic: 'Volume',
    objective: 'Calculate the volume of common solids.',
    explanation: 'Volume measures the space occupied by a three-dimensional object. It is expressed in cubic units.',
    concepts: [
      'Volume|Space occupied by a solid.',
      'Radius|Distance from centre to circular boundary.',
      'Height|Perpendicular distance between bases.',
    ],
    definitions: [
      'Volume|The measure of space occupied by a solid.',
    ],
    formulas: [
      'Cube|V = a³|Side cubed.',
      'Cuboid|V = lbh|Length × breadth × height.',
      'Cylinder|V = πr²h|Base area multiplied by height.',
      'Cone|V = ⅓πr²h|One-third of the corresponding cylinder volume.',
      'Sphere|V = 4/3πr³|Volume of a sphere.',
    ],
    examples: [
      'Find the volume of a cube of side 3 cm.|Use a³.|27 cm³.',
      'Find the volume of a cuboid of dimensions 2 cm, 3 cm and 4 cm.|Multiply all three dimensions.|24 cm³.',
    ],
    applications: [
      'Capacity of tanks.',
      'Packaging and storage.',
      'Construction material estimation.',
    ],
    mistakes: [
      'Using square units for volume.',
      'Forgetting the one-third factor for a cone.',
    ],
    revision: [
      'Volume is measured in cubic units.',
      'Cuboid volume = lbh.',
      'Cylinder volume = πr²h.',
    ],
  ),

  // ============================================================
  // CHAPTER 8 - STATISTICS AND PROBABILITY
  // ============================================================

  'math_8_1': _mathTopic(
    id: 'math_8_1',
    unit: 'Chapter 8 - Statistics and Probability',
    topic: 'Statistics',
    objective: 'Organise, interpret and analyse numerical data.',
    explanation: 'Statistics is the study of collecting, organising, presenting and interpreting data. Data can be represented using tables, charts and frequency distributions.',
    concepts: [
      'Data|Collected information.',
      'Frequency|The number of times a value occurs.',
      'Class Interval|A group or range of data values.',
      'Frequency Distribution|A table showing values or classes and their frequencies.',
    ],
    definitions: [
      'Statistics|The study of collecting, organising, analysing and interpreting data.',
      'Frequency|The number of occurrences of a value.',
      'Class Mark|The midpoint of a class interval.',
    ],
    formulas: [
      'Class Mark| (Upper Limit + Lower Limit)/2|Midpoint of a class interval.',
    ],
    examples: [
      'Find the class mark of the interval 10–20.|Add the limits and divide by 2.|15.',
    ],
    applications: [
      'School examination analysis.',
      'Survey results.',
      'Population studies.',
    ],
    mistakes: [
      'Misreading class limits.',
      'Adding frequencies incorrectly.',
    ],
    revision: [
      'Organise data clearly.',
      'Frequency counts occurrences.',
      'Class mark is the midpoint.',
    ],
  ),

  'math_8_2': _mathTopic(
    id: 'math_8_2',
    unit: 'Chapter 8 - Statistics and Probability',
    topic: 'Measures of Central Tendency',
    objective: 'Calculate mean, median and mode.',
    explanation: 'Measures of central tendency describe the centre of a data set. The three common measures are mean, median and mode.',
    concepts: [
      'Mean|The arithmetic average.',
      'Median|The middle value after arranging data.',
      'Mode|The most frequently occurring value.',
    ],
    definitions: [
      'Mean|The sum of observations divided by the number of observations.',
      'Median|The middle observation in ordered data.',
      'Mode|The observation occurring most frequently.',
    ],
    formulas: [
      'Mean|x̄ = Σx/n|For ungrouped data.',
      'Grouped Mean|x̄ = Σfx/Σf|For frequency data.',
    ],
    examples: [
      'Find the mean of 2,4,6,8.|Add the values and divide by 4.|Mean = 5.',
      'Find the median of 3,5,7,9,11.|The middle value is the third observation.|Median = 7.',
      'Find the mode of 2,3,3,4,5.|Identify the most frequent value.|Mode = 3.',
    ],
    applications: [
      'Finding average examination marks.',
      'Comparing data sets.',
      'Analysing survey responses.',
    ],
    mistakes: [
      'Not arranging data before finding the median.',
      'Dividing by the wrong number of observations.',
      'Confusing mean and mode.',
    ],
    revision: [
      'Mean = sum/count.',
      'Median = middle value after arranging.',
      'Mode = most frequent value.',
    ],
  ),

  'math_8_3': _mathTopic(
    id: 'math_8_3',
    unit: 'Chapter 8 - Statistics and Probability',
    topic: 'Probability',
    objective: 'Calculate the probability of simple events.',
    explanation: 'Probability measures how likely an event is to occur. For equally likely outcomes, probability is the number of favourable outcomes divided by the total number of outcomes.',
    concepts: [
      'Experiment|A process that produces an outcome.',
      'Outcome|A possible result of an experiment.',
      'Event|A collection of outcomes.',
      'Sample Space|The set of all possible outcomes.',
      'Favourable Outcomes|Outcomes satisfying the event.',
    ],
    definitions: [
      'Probability|A numerical measure of the likelihood of an event.',
      'Sample Space|The set of all possible outcomes.',
      'Event|A subset of the sample space.',
    ],
    formulas: [
      'Probability|P(E)=n(E)/n(S)|For equally likely outcomes.',
      'Complement|P(not E)=1−P(E)|Probability that the event does not occur.',
    ],
    examples: [
      'A fair coin is tossed. Find the probability of getting a head.|There is one favourable outcome out of two equally likely outcomes.|P(Head)=1/2.',
      'A fair die is rolled. Find the probability of getting 4.|There is one favourable outcome among six outcomes.|P(4)=1/6.',
    ],
    applications: [
      'Games of chance.',
      'Weather forecasting.',
      'Risk analysis.',
    ],
    mistakes: [
      'Counting favourable outcomes incorrectly.',
      'Using the wrong sample space.',
      'Forgetting that probability lies between 0 and 1.',
    ],
    revision: [
      'P(E)=favourable outcomes/total outcomes.',
      'Probability is between 0 and 1.',
      'P(not E)=1−P(E).',
    ],
  ),
};