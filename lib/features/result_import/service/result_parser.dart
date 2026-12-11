import '../../sgpa/model/subject_model.dart';

/// Abstract parser for university result PDFs
/// Extend this class to add support for different university formats
abstract class ResultParser {
  /// Name of the parser (e.g., "Standard", "MAKAUT", "VTU", "Anna University")
  final String name;

  /// Unique identifier for the parser
  final String id;

  const ResultParser({required this.name, required this.id});

  /// Parse text extracted from a result PDF
  /// Returns [ParsedResult] with semester, SGPA, result status, and subjects
  ParsedResult parse(String text);

  /// Check if this parser can handle the given text
  /// Used for auto-detection
  bool canParse(String text);
}

/// Result of parsing a result PDF
class ParsedResult {
  final int semester;
  final double sgpa;
  final String result; // PASS, FAIL, etc.
  final List<SubjectModel> subjects;

  ParsedResult({
    required this.semester,
    required this.sgpa,
    required this.result,
    required this.subjects,
  });
}

/// Default generic parser - works with standard format
class DefaultResultParser extends ResultParser {
  const DefaultResultParser()
      : super(name: 'Standard Format', id: 'default');

  @override
  ParsedResult parse(String text) {
    final lines = text
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final subjects = <SubjectModel>[];

    // Generic subject pattern: CODE SubjectName Grade CreditPoints Credits
    final rowRegex = RegExp(
      r'^([A-Z]+(?:[-_][A-Z0-9]+)*\d{3,}[A-Z0-9]*)\s+(.+?)\s+([OEA-DFI])\s+(\d+(?:\.\d+)?)\s+(\d+(?:\.\d+)?)\s+(\d+(?:\.\d+)?)$',
    );

    for (final line in lines) {
      final match = rowRegex.firstMatch(line);

      if (match != null) {
        final subjectName = match.group(2) ?? '';
        final gradePoint = double.tryParse(match.group(4) ?? '');
        final credits = double.tryParse(match.group(5) ?? '');

        if (gradePoint != null && credits != null) {
          subjects.add(
            SubjectModel(
              subjectName: subjectName,
              credits: credits,
              gradePoint: gradePoint,
            ),
          );
        }
      }
    }

    // Fallback: old line-by-line format
    if (subjects.isEmpty) {
      _parseOldLineFormat(lines, subjects);
    }

    return ParsedResult(
      semester: _parseSemester(text),
      sgpa: _parseSgpa(text),
      result: _parseResult(text),
      subjects: subjects,
    );
  }

  @override
  bool canParse(String text) => true; // Default fallback always returns true

  static void _parseOldLineFormat(
      List<String> lines, List<SubjectModel> subjects) {
    final subjectCodeRegex = RegExp(
      r'^[A-Z]+(?:[-_][A-Z0-9]+)*\d{3,}[A-Z0-9]*$',
    );

    for (int i = 0; i < lines.length - 5; i++) {
      if (subjectCodeRegex.hasMatch(lines[i])) {
        final subjectName = lines[i + 1];
        final gradePoint = double.tryParse(lines[i + 3]);
        final credits = double.tryParse(lines[i + 4]);

        if (gradePoint != null && credits != null) {
          subjects.add(
            SubjectModel(
              subjectName: subjectName,
              credits: credits,
              gradePoint: gradePoint,
            ),
          );
        }
      }
    }
  }

  static int _parseSemester(String text) {
    final match = RegExp(
      r'\((\d+)(?:st|nd|rd|th)\)\s*SEMESTER',
      caseSensitive: false,
    ).firstMatch(text);

    return int.tryParse(match?.group(1) ?? '1') ?? 1;
  }

  static double _parseSgpa(String text) {
    final match = RegExp(
      r'SGPA.*?SEMESTER\s*:\s*(\d+(?:\.\d+)?)',
      caseSensitive: false,
    ).firstMatch(text);

    return double.tryParse(match?.group(1) ?? '0') ?? 0;
  }

  static String _parseResult(String text) {
    final match = RegExp(
      r'RESULT.*?SEMESTER\s*:\s*([A-Z]+)',
      caseSensitive: false,
    ).firstMatch(text);

    return match?.group(1) ?? 'P';
  }
}

/// Parser registry - manages all available parsers
class ResultParserRegistry {
  static final List<ResultParser> _parsers = [
    const DefaultResultParser(),
    // Add custom parsers here:
    // MAKAUTResultParser(),
    // VTUResultParser(),
    // AnnaUniversityResultParser(),
  ];

  static List<ResultParser> get parsers => _parsers;

  /// Add a custom parser
  static void registerParser(ResultParser parser) {
    if (!_parsers.any((p) => p.id == parser.id)) {
      _parsers.add(parser);
    }
  }

  /// Find the best parser for the given text
  static ResultParser findBestParser(String text) {
    for (final parser in _parsers) {
      if (parser.canParse(text)) {
        return parser;
      }
    }
    return const DefaultResultParser(); // Fallback
  }

  /// Get parser by ID
  static ResultParser? getParser(String id) {
    try {
      return _parsers.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Get all parser names for UI selection
  static List<Map<String, String>> getParserOptions() {
    return _parsers.map((p) => {'id': p.id, 'name': p.name}).toList();
  }
}