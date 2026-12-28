import 'dart:async';
import 'dart:math' as math;
import '../services/api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:markdown/markdown.dart' as md;

class AiTutorScreen extends StatefulWidget {
  final String subject;
  final String unit;
  final String topic;
  final ApiClient apiClient;

  const AiTutorScreen({
    super.key,
    required this.apiClient,
    this.subject = 'General',
    this.unit = '',
    this.topic = 'Class 10 Tamil Nadu State Board',
  });

  @override
  State<AiTutorScreen> createState() => _AiTutorScreenState();
}

class _AiTutorScreenState extends State<AiTutorScreen>
    with TickerProviderStateMixin {
  static const Color lime = Color(0xFFDDDE68);
  static const Color wisteria = Color(0xFFA5B2EB);
  static const Color orange = Color(0xFFDA935D);
  static const Color hide = Color(0xFF676386);
  static const Color suede = Color(0xFF494C65);
  static const Color rock = Color(0xFF2B2D3B);

  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<_ChatMessage> _messages = [];

  late final AnimationController _floatController;
  late final AnimationController _pulseController;
  late final AnimationController _typingController;

  bool _isTyping = false;
String? _conversationId;
  @override
  void initState() {
    super.initState();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _typingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();

    _messages.add(
      _ChatMessage(
        text:
            'Hi! 👋 I am your LearnQuest AI Tutor.\n\n'
            'I can help you understand Class 10 concepts step by step.\n\n'
            'Ask me a question or choose one of the suggestions below.',
        isUser: false,
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    _floatController.dispose();
    _pulseController.dispose();
    _typingController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage([String? preset]) async {
  final text = (preset ?? _controller.text).trim();

  if (text.isEmpty || _isTyping) {
    return;
  }

  FocusScope.of(context).unfocus();

  setState(() {
    _messages.add(
      _ChatMessage(
        text: text,
        isUser: true,
      ),
    );

    _controller.clear();
    _isTyping = true;
  });

  _scrollToBottom();

  try {
    final response = await widget.apiClient.post(
      '/ai-tutor/chat',
      authenticated: true,
      body: {
        'message': text,
        if (widget.subject != 'General')
          'subject': widget.subject,
        if (widget.unit.isNotEmpty)
          'unit': widget.unit,
        if (widget.topic.isNotEmpty)
          'topic': widget.topic,
        if (_conversationId != null)
          'conversationId': _conversationId!,
      },
    );

    final conversationId = response['conversationId'];
    final message = response['message'];

    if (conversationId is! String ||
        message is! Map ||
        message['content'] is! String) {
      throw const FormatException(
        'Unexpected response received from the server.',
      );
    }

    _conversationId = conversationId;

    if (!mounted) return;

    setState(() {
      _isTyping = false;

      _messages.add(
        _ChatMessage(
          text: message['content'] as String,
          isUser: false,
        ),
      );
    });

    _scrollToBottom();
  } on ApiException catch (e) {
    if (!mounted) return;

    setState(() {
      _isTyping = false;

      _messages.add(
        _ChatMessage(
          text: 'Unable to get a tutor response.\n\n${e.message}',
          isUser: false,
        ),
      );
    });

    _scrollToBottom();
  } catch (e) {
    if (!mounted) return;

    setState(() {
      _isTyping = false;

      _messages.add(
        _ChatMessage(
          text:
              'Unable to connect to the AI Tutor. '
              'Please check your connection and try again.',
          isUser: false,
        ),
      );
    });

    _scrollToBottom();
  }
}

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
      );
    });
  }

  String _generateTutorResponse(String question) {
    final q = question.toLowerCase();

    if (q.contains('photosynthesis')) {
      return '🌱 Photosynthesis is the process by which green plants make food.\n\n'
          'Plants use:\n'
          '• Sunlight ☀️\n'
          '• Carbon dioxide from air\n'
          '• Water from the soil\n'
          '• Chlorophyll\n\n'
          'They produce glucose as food and release oxygen.\n\n'
          'Easy memory trick: CO₂ + H₂O + sunlight → glucose + O₂.';
    }

    if (q.contains('respiration')) {
      return '🫁 Respiration is the process of releasing energy from food.\n\n'
          'In aerobic respiration, glucose reacts with oxygen and produces:\n'
          '• Carbon dioxide\n'
          '• Water\n'
          '• Energy (ATP)\n\n'
          'Think of it as the cell\'s energy-releasing process.';
    }

    if (q.contains('electricity') ||
        q.contains('current') ||
        q.contains('voltage') ||
        q.contains('ohm')) {
      return '⚡ Let\'s understand electricity simply.\n\n'
          'Current (I) = flow of electric charge.\n'
          'Voltage (V) = electrical potential difference.\n'
          'Resistance (R) = opposition to current.\n\n'
          'Ohm\'s Law:\n'
          'V = I × R\n\n'
          'So, if resistance stays constant and voltage increases, current also increases.';
    }

    if (q.contains('force') || q.contains('newton')) {
      return '🚀 Newton\'s Second Law tells us:\n\n'
          'F = m × a\n\n'
          'F = force\n'
          'm = mass\n'
          'a = acceleration\n\n'
          'Example: pushing an empty trolley is easier than pushing a heavy trolley because the heavy trolley needs more force for the same acceleration.';
    }

    if (q.contains('reflection')) {
      return '💡 Reflection is the bouncing back of light when it strikes a surface.\n\n'
          'The two important angles are:\n'
          '• Angle of incidence\n'
          '• Angle of reflection\n\n'
          'Law of reflection:\n'
          'Angle of incidence = Angle of reflection.';
    }

    if (q.contains('refraction') ||
        q.contains('lens')) {
      return '🔎 Refraction is the bending of light when it travels from one medium to another because its speed changes.\n\n'
          'A lens uses refraction to form images.\n\n'
          'Convex lens → generally converges light.\n'
          'Concave lens → generally diverges light.';
    }

    if (q.contains('acid') ||
        q.contains('base') ||
        q.contains('ph')) {
      return '🧪 Acids and bases can be understood using the pH scale.\n\n'
          'pH < 7 → acidic\n'
          'pH = 7 → neutral\n'
          'pH > 7 → basic/alkaline\n\n'
          'Examples:\n'
          'Lemon juice → acidic 🍋\n'
          'Pure water → neutral 💧\n'
          'Soap solution → basic 🧼';
    }

    if (q.contains('chemical reaction')) {
      return '🧪 A chemical reaction is a process in which one or more substances change into new substances.\n\n'
          'Common signs include:\n'
          '• Colour change\n'
          '• Gas formation\n'
          '• Temperature change\n'
          '• Formation of a precipitate\n\n'
          'Reactants → Products.';
    }

    if (q.contains('metal') ||
        q.contains('non-metal')) {
      return '🔩 Metals generally are lustrous, malleable, ductile and good conductors of heat and electricity.\n\n'
          'Non-metals generally have opposite properties and are poor conductors, with important exceptions such as graphite.\n\n'
          'A simple memory idea:\n'
          'Metal → usually shiny + strong conductor.';
    }

    if (q.contains('heredity') ||
        q.contains('gene') ||
        q.contains('dna')) {
      return '🧬 Heredity is the transmission of characteristics from parents to offspring.\n\n'
          'Genes are units of heredity and are made of DNA.\n\n'
          'DNA contains genetic information that helps determine characteristics.';
    }

    if (q.contains('ecosystem') ||
        q.contains('food chain')) {
      return '🌳 An ecosystem contains living organisms and their physical environment.\n\n'
          'A simple food chain can be:\n\n'
          '🌱 Grass → 🐛 Insect → 🐸 Frog → 🐍 Snake → 🦅 Eagle\n\n'
          'Energy flows from producers to consumers.';
    }

    if (q.contains('quadratic')) {
      return '📐 A quadratic equation generally has the form:\n\n'
          'ax² + bx + c = 0\n\n'
          'where a ≠ 0.\n\n'
          'The quadratic formula is:\n'
          'x = (-b ± √(b² - 4ac)) / 2a\n\n'
          'The expression b² - 4ac is called the discriminant.';
    }

    if (q.contains('probability')) {
      return '🎲 Probability measures how likely an event is to happen.\n\n'
          'For equally likely outcomes:\n\n'
          'P(E) = Number of favourable outcomes ÷ Total number of outcomes.\n\n'
          'Probability always lies between 0 and 1.';
    }

    if (q.contains('trigonometry') ||
        q.contains('sin') ||
        q.contains('cos')) {
      return '📐 In a right-angled triangle:\n\n'
          'sin θ = Opposite / Hypotenuse\n'
          'cos θ = Adjacent / Hypotenuse\n'
          'tan θ = Opposite / Adjacent\n\n'
          'A useful relation is:\n'
          'tan θ = sin θ / cos θ.';
    }

    if (q.contains('grammar') ||
        q.contains('english') ||
        q.contains('tense')) {
      return '📚 For English grammar, remember that tense tells us when an action happens.\n\n'
          'Present → happens now or regularly.\n'
          'Past → already happened.\n'
          'Future → will happen.\n\n'
          'Example:\n'
          'Present: I study.\n'
          'Past: I studied.\n'
          'Future: I will study.';
    }

    if (q.contains('constitution') ||
        q.contains('democracy') ||
        q.contains('government')) {
      return '🏛️ Democracy is a form of government in which people participate in choosing their representatives.\n\n'
          'Important ideas include:\n'
          '• Equality\n'
          '• Rule of law\n'
          '• Representation\n'
          '• Fundamental rights\n\n'
          'For exams, remember the definition first, then add an example.';
    }

    if (q.contains('hello') ||
        q.contains('hi') ||
        q.contains('hey')) {
      return '👋 Hello, learner!\n\n'
          'I am ready. Ask me a Class 10 question and I\'ll explain it in a simple way.';
    }

    if (q.contains('explain') ||
        q.contains('meaning') ||
        q.contains('what is')) {
      return '💡 Sure! Let\'s learn it step by step.\n\n'
          'Tell me the exact topic or chapter you are studying, and I can explain it with:\n\n'
          '1. Simple definition\n'
          '2. Easy example\n'
          '3. Important formula/fact\n'
          '4. Exam tip\n'
          '5. Quick question for practice.';
    }

    return '🧠 Good question!\n\n'
        'For Class 10 Tamil Nadu State Board, I can help you break a difficult topic into small steps.\n\n'
        'Try asking something specific, such as:\n'
        '• Explain photosynthesis\n'
        '• What is Ohm\'s law?\n'
        '• Explain quadratic equations\n'
        '• What is heredity?\n'
        '• Explain acids and bases\n\n'
        'I\'ll explain it in a student-friendly way.';
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isWide = size.width >= 800;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F3F0),
      appBar: AppBar(
        backgroundColor: rock,
        foregroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 72,
        titleSpacing: 12,
        title: Row(
          children: [
            _AnimatedTutorAvatar(
              controller: _pulseController,
              size: 48,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'AI Learning Tutor',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    widget.subject == 'General'
                        ? 'LearnQuest • Class 10 Tutor'
                        : '${widget.subject} • ${widget.topic}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: lime.withValues(alpha: .18),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.circle,
                    size: 8,
                    color: lime,
                  ),
                  SizedBox(width: 6),
                  Text(
                    'READY',
                    style: TextStyle(
                      color: lime,
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _TutorBackgroundPainter(
                animation: _floatController,
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isWide ? 1050 : 700,
                ),
                child: Column(
                  children: [
                    _buildContextBanner(),
                    _buildSuggestions(),
                    Expanded(
                      child: ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.fromLTRB(
                          18,
                          8,
                          18,
                          18,
                        ),
                        itemCount:
                            _messages.length +
                                (_isTyping ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (_isTyping &&
                              index == _messages.length) {
                            return _buildTyping();
                          }

                          return _buildMessage(
                            _messages[index],
                          );
                        },
                      ),
                    ),
                    _buildInput(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContextBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF494C65),
            Color(0xFF676386),
          ],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: rock.withValues(alpha: .15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: lime,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: Color(0xFF2B2D3B),
              size: 25,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  widget.unit.isEmpty
                      ? 'Learning context'
                      : widget.unit,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  widget.topic,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestions() {
    final suggestions = <String>[
      'Explain photosynthesis simply',
      'What is Ohm\'s law?',
      'Explain quadratic equations',
    ];

    return SizedBox(
      height: 46,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: suggestions.length,
        separatorBuilder: (_, __) =>
            const SizedBox(width: 8),
        itemBuilder: (context, index) {
          return ActionChip(
            onPressed: () => _sendMessage(
              suggestions[index],
            ),
            backgroundColor: Colors.white,
            side: BorderSide(
              color: wisteria.withValues(alpha: .55),
            ),
            avatar: const Icon(
              Icons.lightbulb_outline_rounded,
              size: 17,
              color: Color(0xFF676386),
            ),
            label: Text(
              suggestions[index],
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: rock,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInput() {
    return Container(
      margin: const EdgeInsets.fromLTRB(
        12,
        4,
        12,
        12,
      ),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: rock.withValues(alpha: .12),
            blurRadius: 22,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: wisteria.withValues(alpha: .22),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Voice Tutor can be connected to your voice service here.',
                    ),
                  ),
                );
              },
              icon: const Icon(
                Icons.mic_rounded,
                color: hide,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _controller,
              minLines: 1,
              maxLines: 5,
              textInputAction: TextInputAction.newline,
              decoration: InputDecoration(
                hintText: 'Ask your AI Tutor...',
                filled: true,
                fillColor: const Color(0xFFF3F2EF),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                    const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: lime,
              borderRadius: BorderRadius.circular(18),
            ),
            child: IconButton(
              onPressed: _isTyping
                  ? null
                  : () => _sendMessage(),
              icon: const Icon(
                Icons.arrow_upward_rounded,
                color: rock,
                size: 25,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessage(_ChatMessage message) {
    return Align(
      alignment: message.isUser
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(
          maxWidth: 650,
        ),
        margin: const EdgeInsets.only(
          bottom: 12,
        ),
        child: Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          mainAxisAlignment: message.isUser
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
          children: [
            if (!message.isUser) ...[
              _AnimatedTutorAvatar(
                controller: _pulseController,
                size: 38,
              ),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 13,
                ),
                decoration: BoxDecoration(
                  color: message.isUser
                      ? rock
                      : Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(20),
                    topRight: const Radius.circular(20),
                    bottomLeft:
                        Radius.circular(
                      message.isUser ? 20 : 5,
                    ),
                    bottomRight:
                        Radius.circular(
                      message.isUser ? 5 : 20,
                    ),
                  ),
                  border: message.isUser
                      ? null
                      : Border.all(
                          color:
                              suede.withValues(alpha: .12),
                        ),
                  boxShadow: [
                    BoxShadow(
                      color: rock.withValues(alpha: .07),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: message.isUser
    ? Text(
        message.text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          height: 1.5,
        ),
      )
    : MarkdownBody(
        data: message.text,
        selectable: true,
        extensionSet: md.ExtensionSet.gitHubFlavored,
        styleSheet: MarkdownStyleSheet(
          p: const TextStyle(
            color: rock,
            fontSize: 14,
            height: 1.6,
          ),
          h1: const TextStyle(
            color: rock,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          h2: const TextStyle(
            color: rock,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          h3: const TextStyle(
            color: rock,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          strong: const TextStyle(
            color: rock,
            fontWeight: FontWeight.bold,
          ),
          tableHead: const TextStyle(
            color: rock,
            fontWeight: FontWeight.bold,
          ),
          tableBody: const TextStyle(
            color: rock,
            fontSize: 13,
          ),
          code: const TextStyle(
            color: rock,
            backgroundColor: Color(0xFFF0EFF5),
          ),
        ),
      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTyping() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(
          left: 46,
          bottom: 14,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 13,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: rock.withValues(alpha: .07),
              blurRadius: 12,
            ),
          ],
        ),
        child: AnimatedBuilder(
          animation: _typingController,
          builder: (context, child) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _TypingDot(
                  value: _typingController.value,
                  delay: 0,
                ),
                _TypingDot(
                  value: _typingController.value,
                  delay: .2,
                ),
                _TypingDot(
                  value: _typingController.value,
                  delay: .4,
                ),
                const SizedBox(width: 9),
                const Text(
                  'Tutor is thinking...',
                  style: TextStyle(
                    color: hide,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _AnimatedTutorAvatar extends StatelessWidget {
  final AnimationController controller;
  final double size;

  const _AnimatedTutorAvatar({
    required this.controller,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final dy =
            math.sin(controller.value * math.pi * 2) * 2.5;

        return Transform.translate(
          offset: Offset(0, dy),
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: const Color(0xFFDDDE68),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFDDDE68)
                      .withValues(alpha: .3),
                  blurRadius: 15,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Icon(
              Icons.smart_toy_rounded,
              color: const Color(0xFF2B2D3B),
              size: size * .55,
            ),
          ),
        );
      },
    );
  }
}

class _TypingDot extends StatelessWidget {
  final double value;
  final double delay;

  const _TypingDot({
    required this.value,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final adjusted =
        (value + delay).remainder(1.0);

    final scale =
        .7 + (math.sin(adjusted * math.pi * 2) + 1) * .15;

    return Transform.scale(
      scale: scale,
      child: Container(
        width: 7,
        height: 7,
        margin: const EdgeInsets.only(
          right: 4,
        ),
        decoration: const BoxDecoration(
          color: Color(0xFF676386),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class _TutorBackgroundPainter extends CustomPainter {
  final Animation<double> animation;

  _TutorBackgroundPainter({
    required this.animation,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    final t = animation.value;

    paint.color = const Color(0xFFA5B2EB)
        .withValues(alpha: .08);

    canvas.drawCircle(
      Offset(
        size.width * .12,
        size.height * (.18 + math.sin(t * math.pi * 2) * .02),
      ),
      100,
      paint,
    );

    paint.color = const Color(0xFFDDDE68)
        .withValues(alpha: .09);

    canvas.drawCircle(
      Offset(
        size.width * .88,
        size.height * (.75 + math.cos(t * math.pi * 2) * .02),
      ),
      130,
      paint,
    );

    paint.color = const Color(0xFFDA935D)
        .withValues(alpha: .06);

    canvas.drawCircle(
      Offset(
        size.width * .72,
        size.height * .18,
      ),
      55,
      paint,
    );
  }

  @override
  bool shouldRepaint(
    covariant _TutorBackgroundPainter oldDelegate,
  ) {
    return oldDelegate.animation != animation;
  }
}

class _ChatMessage {
  final String text;
  final bool isUser;

  _ChatMessage({
    required this.text,
    required this.isUser,
  });
}