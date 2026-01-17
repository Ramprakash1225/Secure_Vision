import 'package:flutter/material.dart';
import 'package:secure_vision/screens/image_analysis_screen.dart';
import 'package:secure_vision/screens/voice_memo_screen.dart';
import 'package:secure_vision/screens/pdf_analysis_screen.dart';
import 'package:secure_vision/screens/saved_results_screen.dart';
import 'package:secure_vision/utils/logger.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const ImageAnalysisScreen(),
    const VoiceMemoScreen(),
    const PDFAnalysisScreen(),
    const SavedResultsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    AppLogger.info('HomeScreen initialized with bottom navigation');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/logo/logo_secure_Vision_cropped.png',
              height: 44,
              width: 44,
              //fit: BoxFit.none,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.security, size: 28);
              },
            ),
            const SizedBox(width: 12),
            const Text('Secure Vision'),
          ],
        ),
        centerTitle: true,
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.image),
            label: 'Image',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mic),
            label: 'Voice',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.picture_as_pdf),
            label: 'PDF',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Saved',
          ),
        ],
      ),
    );
  }
}
