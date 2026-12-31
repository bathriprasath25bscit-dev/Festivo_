import 'package:share_plus/share_plus.dart';

import '../core/l10n/app_strings.dart';
import '../models/festival.dart';
import 'festival_calendar_service.dart';

/// Abstract backend for invoking the platform's native share sheet.
abstract class ShareBackend {
  Future<void> shareText({required String text, required String subject});
}

/// Production share backend powered by `share_plus`.
class SharePlusBackend implements ShareBackend {
  @override
  Future<void> shareText({required String text, required String subject}) async {
    await SharePlus.instance.share(
      ShareParams(text: text, subject: subject),
    );
  }
}

/// Formats and shares Tamil festival information, dates, and celebration details.
class FestivalShareService {
  FestivalShareService({ShareBackend? backend})
      : _backend = backend ?? SharePlusBackend();

  final ShareBackend _backend;

  /// Builds a readable summary of [festival] including dates, significance, foods, rituals, and guide.
  static String formatFestivalSummary(
    Festival festival, {
    AppLanguage language = AppLanguage.english,
    DateTime? reference,
  }) {
    final now = reference ?? DateTime.now();
    final nextDate = festival.nextOccurrence(now);
    final formattedNextDate = FestivalCalendarService.formatShortDate(nextDate);
    final daysRemaining = festival.daysUntil(now);
    final isTamil = language == AppLanguage.tamil;

    final buffer = StringBuffer()
      ..writeln('${festival.name} (${festival.tamilName})')
      ..writeln(
        isTamil
            ? 'வகை: ${festival.category} • தமிழ் மாதம்: ${festival.tamilMonth}'
            : 'Category: ${festival.category} • Tamil Month: ${festival.tamilMonth}',
      )
      ..writeln(
        isTamil
            ? 'கொண்டாட்டத் தேதி: ${festival.dateLabel} (அடுத்தது: $formattedNextDate, $daysRemaining நாட்கள்)'
            : 'Celebration Date: ${festival.dateLabel} (Next: $formattedNextDate, in $daysRemaining days)',
      )
      ..writeln()
      ..writeln(festival.shortDescription);

    if (festival.significance.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln(isTamil ? 'கலாச்சார முக்கியத்துவம்:' : 'Cultural Significance:')
        ..writeln(festival.significance);
    }

    if (festival.traditionalFoods.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln(isTamil ? 'பாரம்பரிய உணவுகள்:' : 'Traditional Foods:');
      for (final food in festival.traditionalFoods) {
        buffer.writeln('• $food');
      }
    }

    if (festival.rituals.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln(isTamil ? 'சடங்குகள்:' : 'Rituals:');
      for (final ritual in festival.rituals) {
        buffer.writeln('• $ritual');
      }
    }

    if (festival.guideSteps.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln(isTamil ? 'கொண்டாட்ட வழிகாட்டி:' : 'Celebration Guide:');
      for (var i = 0; i < festival.guideSteps.length; i++) {
        buffer.writeln('${i + 1}. ${festival.guideSteps[i]}');
      }
    }

    buffer
      ..writeln()
      ..write('— Festivo');

    return buffer.toString();
  }

  Future<void> shareFestival(
    Festival festival, {
    AppLanguage language = AppLanguage.english,
    DateTime? reference,
  }) async {
    final text = formatFestivalSummary(
      festival,
      language: language,
      reference: reference,
    );
    await _backend.shareText(
      text: text,
      subject: '${festival.name} (${festival.tamilName}) — ${festival.dateLabel}',
    );
  }
}
