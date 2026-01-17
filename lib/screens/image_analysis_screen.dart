import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:secure_vision/providers/app_provider.dart';
import 'package:secure_vision/providers/language_provider.dart';
import 'package:secure_vision/providers/saved_results_provider.dart';
import 'package:secure_vision/widgets/image_upload_section.dart';
import 'package:secure_vision/widgets/language_toggle.dart';
import 'package:secure_vision/widgets/analysis_results_section.dart';
import 'package:secure_vision/utils/logger.dart';

class ImageAnalysisScreen extends StatefulWidget {
  const ImageAnalysisScreen({super.key});

  @override
  State<ImageAnalysisScreen> createState() => _ImageAnalysisScreenState();
}

class _ImageAnalysisScreenState extends State<ImageAnalysisScreen> {
  @override
  void initState() {
    super.initState();
    AppLogger.info('ImageAnalysisScreen initialized');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.image),
            SizedBox(width: 8),
            Text('Image Analysis'),
          ],
        ),
      ),
      body: Consumer3<AppProvider, LanguageProvider, SavedResultsProvider>(
        builder: (context, appProvider, languageProvider, savedProvider, _) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Language Toggle
                  const LanguageToggleWidget(),
                  const SizedBox(height: 24),

                  // Image Upload Section
                  ImageUploadSection(
                    onImagesSelected: (images) {
                      appProvider.syncImages(images);
                    },
                  ),
                  const SizedBox(height: 24),

                  // Analyze Button
                  if (appProvider.uploadedImages.isNotEmpty)
                    ElevatedButton.icon(
                      onPressed: appProvider.isLoading
                          ? null
                          : () async {
                              final messenger = ScaffoldMessenger.of(context);
                              await appProvider.analyzeImages(languageProvider.locale.languageCode);
                              if (mounted && appProvider.errorMessage != null) {
                                messenger.showSnackBar(
                                  SnackBar(
                                    content: Text(appProvider.errorMessage!),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              } else if (mounted &&
                                  appProvider.analysisResults.isNotEmpty) {
                                // Auto-save results
                                for (int i = 0;
                                    i < appProvider.analysisResults.length;
                                    i++) {
                                  final result = appProvider.analysisResults[i];
                                  final imagePath =
                                      i < appProvider.uploadedImages.length
                                          ? appProvider.uploadedImages[i]
                                          : null;
                                  if (imagePath != null) {
                                    await savedProvider.saveImageResult(
                                        result, imagePath);
                                  }
                                }
                                messenger.showSnackBar(
                                  const SnackBar(
                                    content:
                                        Text('Analysis completed and saved!'),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              }
                            },
                      icon: appProvider.isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : const Icon(Icons.analytics),
                      label: Text(appProvider.isLoading
                          ? 'Analyzing...'
                          : 'Analyze Images'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),

                  if (appProvider.isLoading) ...[
                    const SizedBox(height: 16),
                    const LinearProgressIndicator(),
                  ],

                  const SizedBox(height: 24),

                  // Analysis Results
                  if (appProvider.analysisResults.isNotEmpty)
                    AnalysisResultsSection(
                      results: appProvider.analysisResults,
                      uploadedImages: appProvider.uploadedImages,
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
