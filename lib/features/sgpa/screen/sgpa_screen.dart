import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';

import '../../result_import/service/pdf_text_service.dart';
import '../../result_import/service/result_parser.dart';
import '../../../core/services/pdf_import_limit_service.dart';
import '../../../core/services/rewarded_ad_service.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_config.dart';
import '../widgets/semester_summary_card.dart';
import '../../cgpa/provider/cgpa_provider.dart';
import '../../cgpa/screen/cgpa_screen.dart';
import '../provider/sgpa_provider.dart';
import '../widgets/subject_card.dart';

class SgpaScreen extends ConsumerStatefulWidget {
  const SgpaScreen({super.key});

  @override
  ConsumerState<SgpaScreen> createState() => _SgpaScreenState();
}

class _SgpaScreenState extends ConsumerState<SgpaScreen> {
  bool isSaved = false;
  String selectedParserId = 'default';

  Future<void> importResultPdf() async {
    final notifier = ref.read(sgpaProvider.notifier);
    final semester = ref.read(semesterProvider);
    final parser = ResultParserRegistry.getParser(selectedParserId) ?? const DefaultResultParser();

    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (files == null || files.isEmpty) return;

    final path = files.first.path;
    if (path == null) return;

    try {
      final extractedText = await PdfTextService.extractText(path);
      final parsed = parser.parse(extractedText);

      await notifier.importSubjects(parsed.subjects);
      await notifier.saveSemester(semester);

      await PdfImportLimitService.incrementImportCount();

      ref.invalidate(cgpaProvider);

      setState(() {
        isSaved = true;
      });

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${parsed.subjects.length} subjects imported (${parser.name})'),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppStrings.importFailed}: $e')),
        );
      }
    }
  }

  void handleImportButtonTap() {
    if (!AppConfig.enablePremium) {
      // Check free tier limit
      final limitService = PdfImportLimitService();
      // In a real app, you'd check against maxFreePdfImportsPerMonth
      // For now, always allow
    }

    if (AppConfig.enableRewardedAds && !RewardedAdService.isReady) {
      RewardedAdService.loadRewardedAd();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ad is loading. Please try again in a few seconds.')),
      );
      return;
    }

    if (AppConfig.enableRewardedAds) {
      RewardedAdService.showRewardedAd(
        onRewardEarned: importResultPdf,
        onAdUnavailable: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Ad not available right now. Please try again later.')),
          );
        },
      );
    } else {
      importResultPdf();
    }
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(sgpaProvider.notifier).loadSemester(1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final subjects = ref.watch(sgpaProvider);
    final notifier = ref.read(sgpaProvider.notifier);
    final semester = ref.watch(semesterProvider);
    final sgpa = notifier.calculateSgpa();
    final totalCredits = notifier.totalCredits();
    final creditIndex = notifier.totalCreditPoints();
    final result = sgpa > 0 ? 'PASS' : '--';
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: notifier.isAtFreeLimit ? null : notifier.addSubject,
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.addSubject),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Semester Selector
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardTheme.color,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Text(
                        '${AppStrings.semesterLabel} ',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const Spacer(),
                      DropdownButton<int>(
                        value: semester,
                        items: List.generate(
                          AppConfig.maxSemesters,
                          (index) => DropdownMenuItem(
                            value: index + 1,
                            child: Text('Sem ${index + 1}'),
                          ),
                        ),
                        onChanged: (value) async {
                          ref.read(semesterProvider.notifier).state = value!;
                          await notifier.loadSemester(value);
                          ref.invalidate(cgpaProvider);
                          setState(() => isSaved = false);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Import Result PDF Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: handleImportButtonTap,
                    icon: const Icon(Icons.upload),
                    label: Text(AppStrings.importResult),
                  ),
                ),

                // Parser Selection (if multiple parsers)
                if (ResultParserRegistry.parsers.length > 1) ...[
                  const SizedBox(height: 12),
                  DropdownButton<String>(
                    value: selectedParserId,
                    isExpanded: true,
                    items: ResultParserRegistry.getParserOptions().map((opt) {
                      return DropdownMenuItem(
                        value: opt['id'],
                        child: Text(opt['name']!),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => selectedParserId = value);
                    },
                  ),
                ],

                const SizedBox(height: 12),

                // SGPA Display Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [colorScheme.primary, colorScheme.primary.withOpacity(0.8)],
                    ),
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                        color: colorScheme.primary.withOpacity(0.25),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        AppStrings.yourSGPA,
                        style: TextStyle(
                          color: colorScheme.onPrimary.withOpacity(0.8),
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        sgpa.toStringAsFixed(2),
                        style: const TextStyle(
                          fontSize: 48,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        result,
                        style: TextStyle(
                          color: colorScheme.onPrimary.withOpacity(0.85),
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                SemesterSummaryCard(
                  credits: totalCredits,
                  creditIndex: creditIndex,
                  sgpa: sgpa,
                  result: result,
                ),

                const SizedBox(height: 20),

                // Save Semester Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () async {
                      await notifier.saveSemester(semester);
                      ref.invalidate(cgpaProvider);
                      setState(() => isSaved = true);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Semester $semester saved')),
                        );
                      }
                    },
                    icon: Icon(isSaved ? Icons.check : Icons.save),
                    label: Text(isSaved ? 'Saved' : 'Save Semester'),
                  ),
                ),

                const SizedBox(height: 12),

                // View CGPA Button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CgpaScreen()),
                      );
                    },
                    icon: const Icon(Icons.school),
                    label: const Text('View Overall CGPA'),
                  ),
                ),

                const SizedBox(height: 20),

                // Subjects List
                if (subjects.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(40),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardTheme.color,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.menu_book,
                          size: 48,
                          color: colorScheme.onSurface.withOpacity(0.3),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          AppStrings.noSubjectsAdded,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppStrings.tapToAddSubjects,
                          style: TextStyle(
                            color: colorScheme.onSurface.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: subjects.length,
                    itemBuilder: (context, index) {
                      final subject = subjects[index];
                      return SubjectCard(
                        subject: subject,
                        index: index,
                        onNameChange: (value) {
                          notifier.updateSubjectName(index, value);
                          setState(() => isSaved = false);
                        },
                        onCreditChange: (value) {
                          notifier.updateCredits(index, value);
                          setState(() => isSaved = false);
                        },
                        onGradeChange: (value) {
                          notifier.updateGradePoint(index, value);
                          setState(() => isSaved = false);
                        },
                        onGradeSelect: (grade) {
                          notifier.updateGrade(index, grade);
                          setState(() => isSaved = false);
                        },
                        onDelete: () async {
                          notifier.removeSubject(index);
                          await notifier.saveSemester(semester);
                          ref.invalidate(cgpaProvider);
                          setState(() => isSaved = true);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Changes saved'), duration: Duration(seconds: 1)),
                            );
                          }
                        },
                      );
                    },
                  ),

                const SizedBox(height: 90),
              ],
            ),
          ),
        ),
      ),
    );
  }
}