import 'package:flutter/material.dart';

import '../data/models.dart';
import '../state/app_state.dart';
import '../widgets/common.dart';

/// First screen: pick the app language. English and Hindi are fully
/// translated; more Indian languages are listed as coming soon.
class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  static const _langs = [
    ('en', 'English', 'English', true),
    ('hi', 'हिंदी', 'Hindi', true),
    ('bn', 'বাংলা', 'Bengali', false),
    ('ta', 'தமிழ்', 'Tamil', false),
    ('te', 'తెలుగు', 'Telugu', false),
    ('mr', 'मराठी', 'Marathi', false),
  ];

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(child: BrandMark()),
                  const SizedBox(height: 28),
                  Icon(Icons.translate_rounded, size: 48, color: scheme.primary),
                  const SizedBox(height: 12),
                  Text(s.t('chooseLanguage'),
                      textAlign: TextAlign.center,
                      style: text.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(s.t('chooseLanguageSub'),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: scheme.onSurfaceVariant)),
                  const SizedBox(height: 24),
                  LayoutBuilder(builder: (context, c) {
                    final w = c.maxWidth >= 420
                        ? (c.maxWidth - 12) / 2
                        : c.maxWidth;
                    return Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        for (final l in _langs)
                          SizedBox(
                            width: w,
                            child: _LangTile(
                              native: l.$2,
                              english: l.$3,
                              enabled: l.$4,
                              selected: s.lang == l.$1,
                              soonLabel: s.t('comingSoon'),
                              onTap: () => s.setLang(l.$1),
                            ),
                          ),
                      ],
                    );
                  }),
                  const SizedBox(height: 28),
                  FilledButton(
                    onPressed: () => s.setStage(Stage.onboarding),
                    child: Text(s.t('continue')),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LangTile extends StatelessWidget {
  const _LangTile({
    required this.native,
    required this.english,
    required this.enabled,
    required this.selected,
    required this.soonLabel,
    required this.onTap,
  });

  final String native;
  final String english;
  final bool enabled;
  final bool selected;
  final String soonLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: Material(
        color: selected ? scheme.primaryContainer : scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(native,
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w700)),
                      Text(enabled ? english : '$english • $soonLabel',
                          style: TextStyle(color: scheme.onSurfaceVariant)),
                    ],
                  ),
                ),
                if (selected)
                  Icon(Icons.check_circle_rounded, color: scheme.primary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
