import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:secure_vision/providers/language_provider.dart';
import 'package:secure_vision/providers/saved_results_provider.dart';
import 'package:secure_vision/widgets/language_toggle.dart';
import 'package:secure_vision/widgets/voice_memo_section_enhanced.dart';
import 'package:secure_vision/models/analysis_result.dart';
import 'package:secure_vision/utils/logger.dart';

class VoiceMemoScreen extends StatefulWidget {
  const VoiceMemoScreen({super.key});

  @override
  State<VoiceMemoScreen> createState() => _VoiceMemoScreenState();
}

class _VoiceMemoScreenState extends State<VoiceMemoScreen> {
  @override
  void initState() {
    super.initState();
    AppLogger.info('VoiceMemoScreen initialized');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mic),
            SizedBox(width: 8),
            Text('Voice Memo'),
          ],
        ),
      ),
      body: Consumer2<LanguageProvider, SavedResultsProvider>(
        builder: (context, languageProvider, savedProvider, _) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Language Toggle
                  const LanguageToggleWidget(),
                  const SizedBox(height: 24),

                  // Enhanced Voice Memo Section with modes
                  Builder(
                    builder: (context) {
                      final messenger = ScaffoldMessenger.of(context);
                      return VoiceMemoSectionEnhanced(
                        onShortNoteSaved: (result) async {
                          await savedProvider.saveVoiceResult(result);
                          if (mounted) {
                            messenger.showSnackBar(
                              const SnackBar(
                                content: Text(
                                    'Short voice note analyzed and saved!'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
                        onMeetingSaved: (result) async {
                          // Convert meeting result to analysis result for saving
                          final analysisResult = AnalysisResult(
                            summary: result.summary,
                            detailedContent: result.detailedTranscription,
                            confidenceScore: result.confidenceScore,
                            imagePath: result.audioPath,
                            timestamp: result.timestamp,
                          );
                          await savedProvider.saveVoiceResult(analysisResult);
                          if (mounted) {
                            messenger.showSnackBar(
                              const SnackBar(
                                content: Text(
                                    'Meeting conversation analyzed and saved!'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
