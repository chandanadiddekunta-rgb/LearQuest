import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'services/auth_service.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const LearnQuestApp());
}

class LearnQuestApp extends StatefulWidget {
  const LearnQuestApp({super.key});

  @override
  State<LearnQuestApp> createState() => _LearnQuestAppState();
}

class _LearnQuestAppState extends State<LearnQuestApp> {
  late final AuthService _authService;

  bool _isCheckingSession = true;
  bool _isAuthenticated = false;

  @override
  void initState() {
    super.initState();

    _authService = AuthService();

    _restoreSession();
  }

  Future<void> _restoreSession() async {
    try {
      final user = await _authService.restoreSession();

      if (!mounted) {
        return;
      }

      setState(() {
        _isAuthenticated = user != null;
        _isCheckingSession = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _isAuthenticated = false;
        _isCheckingSession = false;
      });
    }
  }

  void _onAuthenticated() {
    if (!mounted) {
      return;
    }

    setState(() {
      _isAuthenticated = true;
    });
  }

  @override
  void dispose() {
    _authService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LearnQuest',
      theme: AppTheme.lightTheme,
      home: _isCheckingSession
          ? const _SessionLoadingScreen()
          : _isAuthenticated
              ? const HomeScreen()
              : LoginScreen(
                  onAuthenticated: _onAuthenticated,
                ),
    );
  }
}

class _SessionLoadingScreen extends StatelessWidget {
  const _SessionLoadingScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF4F3F0),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 42,
              height: 42,
              child: CircularProgressIndicator(
                strokeWidth: 3,
              ),
            ),
            SizedBox(height: 18),
            Text(
              'Loading LearnQuest...',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: Color(0xFF2B2D3B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}