import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/curriculum_data.dart';
import '../models/subject.dart';
import '../services/api_client.dart';
import '../services/auth_service.dart';
import 'ai_tutor_screen.dart';
import 'game_zone_screen.dart';
import 'login_screen.dart';
import 'subjects_screen.dart';
import 'units_screen.dart';

const Color kDark = Color(0xFF2B2D3B);
const Color kDarkPurple = Color(0xFF494C65);
const Color kPurple = Color(0xFF676386);
const Color kYellow = Color(0xFFDDDE68);
const Color kBlue = Color(0xFFA5B2EB);
const Color kOrange = Color(0xFFDA935D);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final AuthService _authService;
  late final ApiClient _apiClient;

  int _currentIndex = 0;

  bool _isAuthenticated = false;
  bool _isCheckingAuth = true;

  @override
  void initState() {
    super.initState();

    _authService = AuthService();

    // AI Tutor API client uses the token saved by AuthService.
    _apiClient = ApiClient(
      tokenProvider: _authService.getAccessToken,
    );

    _restoreSession();
  }

  @override
  void dispose() {
    _apiClient.dispose();
    _authService.dispose();
    super.dispose();
  }

  // ===========================================================================
  // AUTHENTICATION
  // ===========================================================================

  Future<void> _restoreSession() async {
    try {
      final user = await _authService.restoreSession();

      if (!mounted) {
        return;
      }

      setState(() {
        _isAuthenticated = user != null;
        _isCheckingAuth = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _isAuthenticated = false;
        _isCheckingAuth = false;
      });
    }
  }

  Future<void> _openProfile() async {
    if (_isCheckingAuth) {
      return;
    }

    if (_isAuthenticated) {
      await _showSignOutDialog();
      return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LoginScreen(
          onAuthenticated: () {
            if (!mounted) {
              return;
            }

            setState(() {
              _isAuthenticated = true;
            });

            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  Future<void> _showSignOutDialog() async {
    final shouldSignOut = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Sign out?',
            style: TextStyle(
              color: kDark,
              fontWeight: FontWeight.w900,
            ),
          ),
          content: const Text(
            'Are you sure you want to sign out of your LearnQuest account?',
            style: TextStyle(
              color: kPurple,
              height: 1.45,
            ),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: kPurple,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: FilledButton.styleFrom(
                backgroundColor: kDark,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Sign Out',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (shouldSignOut != true) {
      return;
    }

    await _authService.logout();

    if (!mounted) {
      return;
    }

    setState(() {
      _isAuthenticated = false;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text(
            'You have been signed out.',
            style: TextStyle(
              fontWeight: FontWeight.w700,
            ),
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  // ===========================================================================
  // NAVIGATION
  // ===========================================================================

  void _handleNavigation(int index) {
    switch (index) {
      case 0:
        setState(() {
          _currentIndex = 0;
        });
        break;

      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const SubjectsScreen(),
          ),
        );
        break;

      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const GameZoneScreen(),
          ),
        );
        break;

      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AiTutorScreen(
              apiClient: _apiClient,
            ),
          ),
        );
        break;

      case 4:
        _openProfile();
        break;
    }
  }

  // ===========================================================================
  // SUBJECT NAVIGATION
  // ===========================================================================

  void _openSubject(Subject subject) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => UnitsScreen(
          subject: subject,
        ),
      ),
    );
  }

  // ===========================================================================
  // BUILD
  // ===========================================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F3F0),
      body: SafeArea(
        child: _buildHomeBody(),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildHomeBody() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 850;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            isWide ? 40 : 20,
            18,
            isWide ? 40 : 20,
            30,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 1200,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTopBar(),
                  const SizedBox(height: 22),
                  _buildWelcomeSection(),
                  const SizedBox(height: 28),
                  _buildExploreSubjectsSection(),
                  const SizedBox(height: 28),
                  _buildQuickActions(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ===========================================================================
  // TOP BAR
  // ===========================================================================

  Widget _buildTopBar() {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: kYellow,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.auto_awesome_rounded,
            color: kDark,
            size: 27,
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'LearnQuest',
            style: TextStyle(
              color: kDark,
              fontSize: 21,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.4,
            ),
          ),
        ),
        _buildProfileButton(),
      ],
    );
  }

  Widget _buildProfileButton() {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: _isCheckingAuth ? null : _openProfile,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFE8E6E1),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _isAuthenticated
                    ? Icons.person_rounded
                    : Icons.person_outline_rounded,
                color: kDark,
                size: 20,
              ),
              const SizedBox(width: 7),
              Text(
                _isCheckingAuth
                    ? '...'
                    : _isAuthenticated
                        ? 'Sign Out'
                        : 'Sign In',
                style: const TextStyle(
                  color: kDark,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===========================================================================
  // WELCOME SECTION
  // ===========================================================================

  Widget _buildWelcomeSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: kDark,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -30,
            top: -45,
            child: Transform.rotate(
              angle: math.pi / 7,
              child: Container(
                width: 170,
                height: 170,
                decoration: BoxDecoration(
                  color: kPurple.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
            ),
          ),
          Positioned(
            right: 55,
            bottom: -75,
            child: Container(
              width: 145,
              height: 145,
              decoration: BoxDecoration(
                color: kBlue.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: kYellow,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'CLASS 10 • TAMIL NADU',
                  style: TextStyle(
                    color: kDark,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Learn. Play.\nMaster it.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  height: 1.05,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.1,
                ),
              ),
              const SizedBox(height: 13),
              const Text(
                'Explore your subjects, practise with games, '
                'and learn with your AI Tutor.',
                style: TextStyle(
                  color: Color(0xFFD8D7DE),
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // SUBJECTS
  // ===========================================================================

  Widget _buildExploreSubjectsSection() {
    final List<Subject> subjects = curriculumSubjects;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Explore Subjects',
          style: TextStyle(
            color: kDark,
            fontSize: 23,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.4,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Choose a subject and start learning.',
          style: TextStyle(
            color: kPurple,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 17),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;

            int columns;

            if (width >= 1000) {
              columns = 5;
            } else if (width >= 700) {
              columns = 3;
            } else if (width >= 450) {
              columns = 2;
            } else {
              columns = 1;
            }

            if (subjects.isEmpty) {
              return _buildEmptySubjects();
            }

            const spacing = 13.0;
            final cardWidth =
                (width - (spacing * (columns - 1))) / columns;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final subject in subjects)
                  SizedBox(
                    width: cardWidth,
                    child: _buildSubjectCard(subject),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildEmptySubjects() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Text(
        'No subjects available yet.',
        style: TextStyle(
          color: kPurple,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildSubjectCard(Subject subject) {
    final color = _subjectColor(subject);

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(23),
      child: InkWell(
        onTap: () => _openSubject(subject),
        borderRadius: BorderRadius.circular(23),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(23),
            border: Border.all(
              color: const Color(0xFFE9E7E2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.20),
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Icon(
                  _subjectIcon(subject),
                  color: kDark,
                  size: 27,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                subject.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: kDark,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 7),
              const Row(
                children: [
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: kPurple,
                    size: 17,
                  ),
                  SizedBox(width: 5),
                  Text(
                    'Explore',
                    style: TextStyle(
                      color: kPurple,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _subjectColor(Subject subject) {
    final name = subject.name.toLowerCase();

    if (name.contains('tamil')) {
      return kOrange;
    }

    if (name.contains('english')) {
      return kBlue;
    }

    if (name.contains('math')) {
      return kYellow;
    }

    if (name.contains('science')) {
      return kPurple;
    }

    if (name.contains('social')) {
      return kDarkPurple;
    }

    return kBlue;
  }

  IconData _subjectIcon(Subject subject) {
    final name = subject.name.toLowerCase();

    if (name.contains('tamil')) {
      return Icons.menu_book_rounded;
    }

    if (name.contains('english')) {
      return Icons.translate_rounded;
    }

    if (name.contains('math')) {
      return Icons.calculate_rounded;
    }

    if (name.contains('science')) {
      return Icons.science_rounded;
    }

    if (name.contains('social')) {
      return Icons.public_rounded;
    }

    return Icons.school_rounded;
  }

  // ===========================================================================
  // QUICK ACTIONS
  // ===========================================================================

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Keep Learning',
          style: TextStyle(
            color: kDark,
            fontSize: 23,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.4,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'LearnQuest tools to help you practise.',
          style: TextStyle(
            color: kPurple,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 17),
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 650) {
              return Column(
                children: [
                  _buildGameZoneCard(),
                  const SizedBox(height: 14),
                  _buildAiTutorCard(),
                ],
              );
            }

            return Row(
              children: [
                Expanded(
                  child: _buildGameZoneCard(),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _buildAiTutorCard(),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildGameZoneCard() {
    return _buildActionCard(
      color: kOrange,
      icon: Icons.sports_esports_rounded,
      title: 'Game Zone',
      description:
          'Play simulations, take quizzes, earn XP and badges.',
      buttonText: 'Open Game Zone',
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const GameZoneScreen(),
          ),
        );
      },
    );
  }

  Widget _buildAiTutorCard() {
    return _buildActionCard(
      color: kBlue,
      icon: Icons.psychology_rounded,
      title: 'AI Tutor',
      description:
          'Ask questions and get help while you study.',
      buttonText: 'Open AI Tutor',
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AiTutorScreen(
              apiClient: _apiClient,
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionCard({
    required Color color,
    required IconData icon,
    required String title,
    required String description,
    required String buttonText,
    required VoidCallback onPressed,
  }) {
    return Container(
      padding: const EdgeInsets.all(21),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 53,
            height: 53,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.65),
              borderRadius: BorderRadius.circular(17),
            ),
            child: Icon(
              icon,
              color: kDark,
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              color: kDark,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            description,
            style: const TextStyle(
              color: kDarkPurple,
              fontSize: 12,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 17),
          SizedBox(
            width: double.infinity,
            height: 45,
            child: FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                backgroundColor: kDark,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Text(
                buttonText,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // BOTTOM NAVIGATION
  // ===========================================================================

  Widget _buildBottomNavigationBar() {
    return NavigationBar(
      selectedIndex: _currentIndex,
      onDestinationSelected: (index) {
        if (index == 4) {
          _openProfile();
          return;
        }

        _handleNavigation(index);
      },
      backgroundColor: Colors.white,
      indicatorColor: kYellow,
      elevation: 4,
      height: 70,
      destinations: [
        const NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        const NavigationDestination(
          icon: Icon(Icons.menu_book_outlined),
          selectedIcon: Icon(Icons.menu_book_rounded),
          label: 'Subjects',
        ),
        const NavigationDestination(
          icon: Icon(Icons.sports_esports_outlined),
          selectedIcon: Icon(Icons.sports_esports_rounded),
          label: 'Games',
        ),
        const NavigationDestination(
          icon: Icon(Icons.psychology_outlined),
          selectedIcon: Icon(Icons.psychology_rounded),
          label: 'AI Tutor',
        ),
        NavigationDestination(
          icon: Icon(
            _isAuthenticated
                ? Icons.person_outline_rounded
                : Icons.login_rounded,
          ),
          selectedIcon: Icon(
            _isAuthenticated
                ? Icons.person_rounded
                : Icons.login_rounded,
          ),
          label: _isCheckingAuth
              ? 'Profile'
              : _isAuthenticated
                  ? 'Sign Out'
                  : 'Sign In',
        ),
      ],
    );
  }
}