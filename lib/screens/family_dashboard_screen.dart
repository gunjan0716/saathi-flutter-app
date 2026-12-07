import 'package:flutter/material.dart';

import '../data/models.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class FamilyDashboardScreen extends StatelessWidget {
  const FamilyDashboardScreen({super.key, required this.onOpenSeva});

  final VoidCallback onOpenSeva;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return PageFrame(
      title: '${s.t('hello')}, ${s.familyName} 👋',
      subtitle: s.t('dashSub'),
      trailing: const LangToggle(),
      children: [
        const _ParentStatusCard(),
        TwoColumn(
          left: const [_WeekCard(), _MedStatusCard()],
          right: [_QuickActions(onOpenSeva: onOpenSeva), const _ActivityCard()],
        ),
      ],
    );
  }
}

(String, Color, IconData) statusInfo(AppState s) => switch (s.status) {
      CheckInStatus.ok =>
        (s.t('statusOk'), AppTheme.green, Icons.check_circle_rounded),
      CheckInStatus.pending =>
        (s.t('statusPending'), AppTheme.amber, Icons.schedule_rounded),
      CheckInStatus.missed =>
        (s.t('statusMissed'), AppTheme.danger, Icons.warning_rounded),
    };

class _ParentStatusCard extends StatelessWidget {
  const _ParentStatusCard();

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    final (label, color, icon) = statusInfo(s);
    final moodEmoji = {
      'moodGreat': '😊',
      'moodGood': '🙂',
      'moodOkay': '😐',
      'moodLow': '😔',
    };

    final stats = [
      (
        Icons.favorite_rounded,
        s.t('lastCheckIn'),
        s.lastCheckIn == null ? '—' : fmtTime(s.lastCheckIn!)
      ),
      (
        Icons.emoji_emotions_rounded,
        s.t('mood'),
        s.mood == null ? '—' : '${moodEmoji[s.mood]} ${s.t(s.mood!)}'
      ),
      (Icons.medication_rounded, s.t('adherence'), '${s.todayAdherence}%'),
      (Icons.alarm_rounded, s.t('checkInBy'), fmtTod(s.checkInBy)),
    ];

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 16,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: scheme.primaryContainer,
                child: Text('KS',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: scheme.primary)),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.parentName,
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800)),
                  Text('${s.parentAge} ${s.t('yrs')} • ${s.parentCity}',
                      style: TextStyle(color: scheme.onSurfaceVariant)),
                ],
              ),
              StatusPill(label: label, color: color, icon: icon),
            ],
          ),
          if (s.status == CheckInStatus.missed) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.danger.withAlpha(24),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.warning_amber_rounded,
                      color: AppTheme.danger),
                  const SizedBox(width: 10),
                  Expanded(child: Text(s.t('missedBanner'))),
                  const SizedBox(width: 10),
                  FilledButton(
                    style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.danger,
                        minimumSize: const Size(0, 40)),
                    onPressed: () =>
                        toast(context, '${s.t('calling')} ${s.parentName}…'),
                    child: Text(s.t('callNow')),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          LayoutBuilder(builder: (context, c) {
            final cols = c.maxWidth >= 700 ? 4 : 2;
            final w = (c.maxWidth - (cols - 1) * 12) / cols;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final st in stats)
                  SizedBox(
                    width: w,
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerHighest.withAlpha(140),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(st.$1, color: scheme.primary, size: 20),
                          const SizedBox(height: 8),
                          Text(st.$2,
                              style: TextStyle(
                                  color: scheme.onSurfaceVariant,
                                  fontSize: 12)),
                          const SizedBox(height: 2),
                          Text(st.$3,
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w800)),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _WeekCard extends StatelessWidget {
  const _WeekCard();

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    final days = S.weekdays(s.lang);
    final now = DateTime.now();
    final values = s.week;

    return SectionCard(
      title: s.t('thisWeek'),
      child: SizedBox(
        height: 180,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (var i = 0; i < 7; i++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('${values[i]}%',
                          style: const TextStyle(
                              fontSize: 11, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        height: (110 * values[i] / 100).clamp(4, 110).toDouble(),
                        decoration: BoxDecoration(
                          color: values[i] >= 80
                              ? AppTheme.green
                              : (values[i] >= 50
                                  ? AppTheme.amber
                                  : AppTheme.danger),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        days[now.subtract(Duration(days: 6 - i)).weekday - 1],
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight:
                                i == 6 ? FontWeight.w800 : FontWeight.w400,
                            color: i == 6
                                ? scheme.primary
                                : scheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _MedStatusCard extends StatelessWidget {
  const _MedStatusCard();

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return SectionCard(
      title: s.t('medStatus'),
      trailing: TextButton.icon(
        icon: const Icon(Icons.notifications_active_rounded, size: 18),
        label: Text(s.t('sendReminder')),
        onPressed: () => toast(context, s.t('reminderSent')),
      ),
      child: Column(
        children: [
          for (final m in s.medicines)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.medication_rounded,
                  color: m.taken ? AppTheme.green : AppTheme.amber),
              title: Text(m.name,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(fmtTod(m.time)),
              trailing: StatusPill(
                label: m.taken ? s.t('taken') : s.t('pending'),
                color: m.taken ? AppTheme.green : AppTheme.amber,
              ),
            ),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({required this.onOpenSeva});

  final VoidCallback onOpenSeva;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return SectionCard(
      title: s.t('quickActions'),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          FilledButton.icon(
            icon: const Icon(Icons.call_rounded),
            label: Text(s.t('call')),
            onPressed: () =>
                toast(context, '${s.t('calling')} ${s.parentName}…'),
          ),
          FilledButton.tonalIcon(
            icon: const Icon(Icons.videocam_rounded),
            label: Text(s.t('videoCall')),
            onPressed: () =>
                toast(context, '${s.t('calling')} ${s.parentName}…'),
          ),
          OutlinedButton.icon(
            icon: const Icon(Icons.volunteer_activism_rounded),
            label: Text(s.t('bookSeva')),
            onPressed: onOpenSeva,
          ),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard();

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    final items = s.activity.take(7).toList();
    return SectionCard(
      title: s.t('recentActivity'),
      child: items.isEmpty
          ? Text(s.t('noActivity'))
          : Column(
              children: [
                for (final a in items)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      radius: 18,
                      backgroundColor: a.key == 'actSos'
                          ? AppTheme.danger.withAlpha(36)
                          : scheme.primaryContainer,
                      child: Icon(a.icon,
                          size: 18,
                          color: a.key == 'actSos'
                              ? AppTheme.danger
                              : scheme.primary),
                    ),
                    title: Text('${s.t(a.key)}${a.extra}'),
                    trailing: Text(fmtTime(a.time),
                        style: TextStyle(color: scheme.onSurfaceVariant)),
                  ),
              ],
            ),
    );
  }
}
