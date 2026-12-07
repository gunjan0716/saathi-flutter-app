import 'package:flutter/material.dart';

import '../data/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class ParentHomeScreen extends StatelessWidget {
  const ParentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final h = DateTime.now().hour;
    final greet = h < 12
        ? s.t('goodMorning')
        : (h < 17 ? s.t('goodAfternoon') : s.t('goodEvening'));

    return PageFrame(
      title: '$greet, ${s.parentName.split(' ').first} ji 🙏',
      subtitle: s.t('tagline'),
      trailing: const LangToggle(),
      children: const [
        TwoColumn(
          left: [_CheckInCard(), _MoodCard()],
          right: [_SosCard(), _TodayMedsCard(), _FamilyCallCard()],
        ),
      ],
    );
  }
}

class _CheckInCard extends StatelessWidget {
  const _CheckInCard();

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    final checked = s.status == CheckInStatus.ok;
    final color = checked ? AppTheme.green : scheme.primary;

    return SectionCard(
      title: s.t('dailyCheckIn'),
      child: Center(
        child: Column(
          children: [
            const SizedBox(height: 8),
            Material(
              color: color,
              shape: const CircleBorder(),
              elevation: 8,
              shadowColor: color.withAlpha(120),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: checked ? null : s.checkIn,
                child: SizedBox(
                  width: 190,
                  height: 190,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                          checked
                              ? Icons.check_rounded
                              : Icons.favorite_rounded,
                          color: Colors.white,
                          size: 60),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          checked ? s.t('checkedIn') : s.t('imOk'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w800),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              checked
                  ? '${s.t('lastCheckIn')}: ${fmtTime(s.lastCheckIn!)}'
                  : '${s.t('checkInBefore')} ${fmtTod(s.checkInBy)}',
              textAlign: TextAlign.center,
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

class _MoodCard extends StatelessWidget {
  const _MoodCard();

  static const moods = [
    ('😊', 'moodGreat'),
    ('🙂', 'moodGood'),
    ('😐', 'moodOkay'),
    ('😔', 'moodLow'),
  ];

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return SectionCard(
      title: s.t('howFeeling'),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          for (final m in moods)
            ChoiceChip(
              label: Text('${m.$1}  ${s.t(m.$2)}',
                  style: const TextStyle(fontSize: 16)),
              selected: s.mood == m.$2,
              onSelected: (_) => s.setMood(m.$2),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            ),
        ],
      ),
    );
  }
}

class _SosCard extends StatelessWidget {
  const _SosCard();

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return SectionCard(
      color: AppTheme.danger.withAlpha(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: AppTheme.danger,
              foregroundColor: Colors.white,
              minimumSize: const Size(0, 64),
              textStyle:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            icon: const Icon(Icons.sos_rounded, size: 30),
            label: Text(s.t('sos')),
            onPressed: () async {
              final ok = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  icon: const Icon(Icons.sos_rounded,
                      color: AppTheme.danger, size: 40),
                  title: Text(s.t('sosConfirm')),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(s.t('cancel'))),
                    FilledButton(
                        style: FilledButton.styleFrom(
                            backgroundColor: AppTheme.danger),
                        onPressed: () => Navigator.pop(ctx, true),
                        child: Text(s.t('send'))),
                  ],
                ),
              );
              if (ok == true && context.mounted) {
                s.sendSos();
                toast(context, s.t('sosSent'));
              }
            },
          ),
          const SizedBox(height: 10),
          Text(s.t('sosHelp'), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _TodayMedsCard extends StatelessWidget {
  const _TodayMedsCard();

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    return SectionCard(
      title: s.t('todaysMeds'),
      trailing: Text('${s.takenCount}/${s.medicines.length}',
          style: TextStyle(
              color: scheme.primary, fontWeight: FontWeight.w800, fontSize: 18)),
      child: Column(
        children: [
          for (final m in s.medicines)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: m.taken
                    ? AppTheme.green.withAlpha(40)
                    : scheme.primaryContainer,
                child: Icon(Icons.medication_rounded,
                    color: m.taken ? AppTheme.green : scheme.primary),
              ),
              title: Text(m.name,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text('${fmtTod(m.time)} • ${m.dose}'),
              trailing: m.taken
                  ? const Icon(Icons.check_circle_rounded,
                      color: AppTheme.green, size: 32)
                  : FilledButton.tonal(
                      style: FilledButton.styleFrom(minimumSize: const Size(0, 40)),
                      onPressed: () => s.toggleMedicine(m),
                      child: Text(s.t('markTaken')),
                    ),
            ),
        ],
      ),
    );
  }
}

class _FamilyCallCard extends StatelessWidget {
  const _FamilyCallCard();

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return SectionCard(
      title: s.t('callFamily'),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              icon: const Icon(Icons.call_rounded),
              label: Text('${s.t('call')} ${s.familyName}'),
              onPressed: () =>
                  toast(context, '${s.t('calling')} ${s.familyName}…'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton.icon(
              icon: const Icon(Icons.videocam_rounded),
              label: Text(s.t('videoCall')),
              onPressed: () =>
                  toast(context, '${s.t('calling')} ${s.familyName}…'),
            ),
          ),
        ],
      ),
    );
  }
}
