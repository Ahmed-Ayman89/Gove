import 'dart:async';
import 'package:flutter/material.dart';
import '../../Auth/view/cheak_email_view.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  // late AnimationController _controller;
  // late Animation<Offset> _slideAnimation;
  // late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), _navigateToCheckEmail);
  }

  void _navigateToCheckEmail() {
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const CheckEmailView(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
            'lib/core/assets/Dakahlya_Governorate-removebg-preview.png'),
      ),
    );
  }
}
