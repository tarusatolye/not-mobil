import 'package:flutter/material.dart';
import 'package:saber/components/home/sentry_consent_dialog.dart';
import 'package:saber/components/settings/settings_subtitle.dart';
import 'package:saber/data/prefs.dart';
import 'package:saber/data/sentry/sentry_init.dart';
import 'package:saber/i18n/strings.g.dart';
import 'package:saber/tarus/tarus_ikon.dart';

class const SettingsSentryConsent({super.key}) extends StatelessWidget {
  String _getSubtitle() {
    final isActive = isSentryEnabled;
    if (isActive) {
      final willStayActive = stows.sentryConsent.value == .granted;
      return willStayActive
          ? t.settings.prefDescriptions.sentry.active
          : t.settings.prefDescriptions.sentry.activeUntilRestart;
    } else {
      final willStayInactive = stows.sentryConsent.value != .granted;
      return willStayInactive
          ? t.settings.prefDescriptions.sentry.inactive
          : t.settings.prefDescriptions.sentry.inactiveUntilRestart;
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = t.settings.prefLabels.sentry;
    return ValueListenableBuilder(
      valueListenable: stows.sentryConsent,
      builder: (context, consent, child) {
        return AyarSatiri(
          ikon: TarusIkon.hataBildir,
          baslik: title,
          aciklama: _getSubtitle(),
          degisti: consent != stows.sentryConsent.defaultValue,
          onTap: () => SentryConsentDialog.show(context),
        );
      },
    );
  }
}
